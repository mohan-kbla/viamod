class ImportClientsController < ApplicationController
  before_action :set_import_client, only: [:show]

  def index
    @import_clients = ImportClient.all.order(createdAt: :desc)
    @new_client = ImportClient.new
  end

  def show
    authorize @import_client
    @schemas = @import_client.schemas.where(isActive: true).order(version: :desc)
    @jobs = @import_client.jobs.order(createdAt: :desc)
    @new_schema = ImportSchema.new
  end

  def create
    @client = ImportClient.new(client_params)
    authorize @client
    
    if ImportClient.exists?(code: @client.code)
      redirect_to import_clients_path, alert: "Import client code '#{@client.code}' already exists."
      return
    end

    if @client.save
      redirect_to import_client_path(@client), notice: "Import client created successfully."
    else
      redirect_to import_clients_path, alert: "Failed to create client: #{@client.errors.full_messages.join(', ')}"
    end
  end

  private

  def set_import_client
    @import_client = ImportClient.find(params[:id])
  end

  def client_params
    params.require(:import_client).permit(:code, :name, :description)
  end
end
