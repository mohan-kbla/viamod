class ClientsController < ApplicationController
  before_action :set_client, only: [:show, :edit, :update, :destroy]

  def index
    @q = Client.ransack(params[:q])
    @clients = @q.result.includes(:client_contacts).order(createdAt: :desc)
    
    # Simple search fallback if needed, but ransack is good
  end

  def show
    authorize @client
  end

  def new
    @client = Client.new
    @branches = Branch.all
  end

  def create
    @client = Client.new(client_params)
    authorize @client
    
    # Replicate NestJS code conflict check
    if Client.exists?(code: @client.code)
      @branches = Branch.all
      @client.errors.add(:code, "is already in use")
      render :new, status: :unprocessable_entity
      return
    end

    if @client.save
      save_contacts
      redirect_to client_path(@client), notice: "Client created successfully."
    else
      @branches = Branch.all
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @client
    @branches = Branch.all
  end

  def update
    authorize @client
    if @client.update(client_params)
      save_contacts
      redirect_to client_path(@client), notice: "Client updated successfully."
    else
      @branches = Branch.all
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @client
    @client.destroy
    redirect_to clients_path, notice: "Client deleted successfully."
  end

  private

  def set_client
    @client = Client.find(params[:id])
  end

  def client_params
    params.require(:client).permit(
      :code, :name, :industry, :gst, :pan, :website, :city, :state, :country,
      :manager, :status, :branchId, :contractTitle, :startDate, :endDate,
      :slaTarget, :billingCycle, :paymentTerms, :currency
    )
  end

  def save_contacts
    contacts_params = params[:contacts] || []
    
    # Replicate NestJS transaction flow: clear all contacts, then recreate
    Client.transaction do
      @client.client_contacts.destroy_all
      contacts_params.each do |c|
        next if c[:name].blank? || c[:email].blank?
        ClientContact.create!(
          clientId: @client.id,
          name: c[:name],
          designation: c[:designation],
          email: c[:email],
          phone: c[:phone],
          isPrimary: c[:isPrimary] == 'true' || c[:isPrimary] == '1'
        )
      end
    end
  end
end
