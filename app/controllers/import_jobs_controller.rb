require 'roo'

class ImportJobsController < ApplicationController
  before_action :set_job, only: [:show, :destroy]

  def show
    authorize @job
    @records = @job.import_records.order(rowIndex: :asc)
  end

  def create
    @client = ImportClient.find(params[:import_client_id])
    file = params[:file]
    schema_id = params[:schemaId]

    if file.nil?
      redirect_to import_client_path(@client), alert: "Please upload an Excel file."
      return
    end

    # Save physical file
    uploads_dir = Rails.root.join('uploads', 'imports')
    FileUtils.mkdir_p(uploads_dir)
    
    file_name = "#{SecureRandom.uuid}#{File.extname(file.original_filename)}"
    file_path = File.join(uploads_dir, file_name)
    File.open(file_path, 'wb') do |f|
      f.write(file.read)
    end

    # Resolve schema
    mappings = {}
    if schema_id.present?
      schema = ImportSchema.find(schema_id)
      mappings = schema.mappings || {}
    end

    # Parse Excel
    xlsx = Roo::Spreadsheet.open(file_path)
    sheet = xlsx.sheet(0)
    
    # Extract headers
    detected_headers = sheet.row(1).map(&:to_s).map(&:strip)
    total_rows = sheet.last_row - 1 # excluding header row

    # Create job
    @job = ImportJob.create!(
      clientId: @client.id,
      schemaId: schema_id.presence,
      fileName: file_name,
      originalName: file.original_filename,
      fileSize: File.size(file_path),
      sheetName: xlsx.sheets.first,
      status: 'PROCESSING',
      totalRows: total_rows,
      detectedHeaders: detected_headers,
      startedAt: Time.now,
      createdBy: current_user.id
    )

    errors = []
    records_to_create = []
    valid_rows = 0
    error_rows = 0

    # Parse rows starting from 2
    (2..sheet.last_row).each do |r_idx|
      raw_row = {}
      detected_headers.each_with_index do |header, c_idx|
        raw_row[header] = sheet.cell(r_idx, c_idx + 1)
      end

      row_errors = []
      mapped_data = {}

      if mappings.any?
        mappings.each do |header, entry|
          entry = entry.with_indifferent_access
          raw_value = raw_row[header] || entry[:defaultValue]
          
          err = validate_value(raw_value, entry, header, r_idx)
          if err
            row_errors << err
            errors << { row: r_idx, column: header, message: err }
          end
          mapped_data[entry[:canonicalName]] = cast_value(raw_value, entry[:dataType])
        end
      else
        # No schema mapping - auto camelCase headers
        raw_row.each do |h, val|
          canonical = h.to_s.downcase.gsub(/[^a-z0-9]+(.)/) { $1.upcase }.gsub(/^[^a-z]+/, '')
          mapped_data[canonical] = val
        end
      end

      has_errors = row_errors.any?
      if has_errors
        error_rows += 1
      else
        valid_rows += 1
      end

      records_to_create << {
        clientId: @client.id,
        jobId: @job.id,
        rowIndex: r_idx,
        data: mapped_data.to_json,
        rawData: raw_row.to_json,
        status: has_errors ? 'INVALID' : 'VALID',
        errors: has_errors ? row_errors.to_json : nil,
        createdAt: Time.now
      }
    end

    # Bulk insert records
    ImportRecord.insert_all(records_to_create) if records_to_create.any?

    final_status = errors.any? ? (valid_rows > 0 ? 'COMPLETED_WITH_ERRORS' : 'FAILED') : 'COMPLETED'

    @job.update!(
      status: final_status,
      processedRows: total_rows,
      validRows: valid_rows,
      errorRows: error_rows,
      errors: errors,
      completedAt: Time.now
    )

    redirect_to import_job_path(@job), notice: "Excel import job processed."
  end

  def destroy
    authorize @job
    ImportRecord.where(jobId: @job.id).delete_all
    
    # Remove file
    file_path = Rails.root.join('uploads', 'imports', @job.fileName)
    File.delete(file_path) if File.exist?(file_path)

    @job.destroy
    redirect_to import_client_path(@job.clientId), notice: "Import job and records deleted."
  end

  private

  def set_job
    @job = ImportJob.find(params[:id])
  end

  def validate_value(value, entry, header, row_index)
    if value.blank?
      return "Row #{row_index}: '#{header}' is required" if entry[:required]
      return nil
    end

    str = value.to_s.strip

    case entry[:dataType].to_s.downcase
    when 'number'
      return "Row #{row_index}: '#{header}' must be a number, got '#{str}'" if (Float(str) rescue nil).nil?
    when 'date'
      return "Row #{row_index}: '#{header}' must be a valid date, got '#{str}'" if (Date.parse(str) rescue nil).nil?
    when 'boolean'
      unless ['true', 'false', '1', '0', 'yes', 'no'].include?(str.downcase)
        return "Row #{row_index}: '#{header}' must be a boolean, got '#{str}'"
      end
    when 'email'
      unless str =~ /\A[^\s@]+@[^\s@]+\.[^\s@]+\z/
        return "Row #{row_index}: '#{header}' must be a valid email, got '#{str}'"
      end
    when 'phone'
      unless str =~ /\A\+?[\d\s\-()]{7,15}\z/
        return "Row #{row_index}: '#{header}' must be a valid phone, got '#{str}'"
      end
    end
    nil
  end

  def cast_value(value, data_type)
    return nil if value.blank?
    str = value.to_s.strip

    case data_type.to_s.downcase
    when 'number'
      str.include?('.') ? str.to_f : str.to_i
    when 'boolean'
      ['true', '1', 'yes'].include?(str.downcase)
    when 'date'
      Date.parse(str).to_s rescue str
    else
      str
    end
  end
end
