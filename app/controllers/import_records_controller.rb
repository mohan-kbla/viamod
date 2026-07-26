class ImportRecordsController < ApplicationController
  def update
    @record = ImportRecord.find(params[:id])
    authorize @record
    
    # Merge edited fields into the data JSON hash
    existing_data = @record.data || {}
    new_fields = params[:data] || {}

    new_fields.each do |k, v|
      existing_data[k] = v
    end

    # Clear errors and mark as valid
    if @record.update(data: existing_data, status: 'VALID', errors: nil)
      
      # Recalculate job errors count
      job = @record.import_job
      error_rows = job.import_records.where(status: 'INVALID').count
      valid_rows = job.import_records.where(status: 'VALID').count
      final_status = error_rows > 0 ? (valid_rows > 0 ? 'COMPLETED_WITH_ERRORS' : 'FAILED') : 'COMPLETED'
      
      job.update!(
        errorRows: error_rows,
        validRows: valid_rows,
        status: final_status
      )

      respond_to do |format|
        format.html { redirect_to import_job_path(job), notice: "Record updated and marked as valid." }
        format.json { render json: @record }
      end
    else
      respond_to do |format|
        format.html { redirect_to import_job_path(job), alert: "Failed to update record." }
        format.json { render json: @record.errors, status: :unprocessable_entity }
      end
    end
  end
end
