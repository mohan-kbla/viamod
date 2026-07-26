class ImportSchemasController < ApplicationController
  def create
    @client = ImportClient.find(params[:import_client_id])
    @schema = ImportSchema.new(schema_params)
    @schema.clientId = @client.id
    authorize @schema

    # Parse and construct mappings JSON
    # mappings format: { "excel_header" => { canonicalName: "field", dataType: "string", required: true, validationRules: [] } }
    headers = params[:headers] || []
    canonicals = params[:canonicals] || []
    types = params[:types] || []
    requireds = params[:requireds] || []

    mappings = {}
    headers.each_with_index do |header, idx|
      next if header.blank?
      mappings[header] = {
        canonicalName: canonicals[idx].presence || header.parameterize.underscore,
        dataType: types[idx].presence || 'string',
        required: requireds[idx] == '1',
        validationRules: []
      }
    end

    @schema.mappings = mappings
    @schema.detectedHeaders = mappings.keys

    if @schema.save
      redirect_to import_client_path(@client), notice: "Schema saved successfully."
    else
      redirect_to import_client_path(@client), alert: "Failed to save schema: #{@schema.errors.full_messages.join(', ')}"
    end
  end

  private

  def schema_params
    params.require(:import_schema).permit(:name, :description)
  end
end
