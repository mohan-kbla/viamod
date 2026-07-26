class BpoCampaignsController < ApplicationController
  before_action :set_campaign, only: [:show]

  def index
    # Load stats
    @active_campaigns = BpoCampaign.where(isActive: true).count
    @total_agents = BpoAgent.count
    @open_tickets = Ticket.where(status: ['OPEN', 'IN_PROGRESS']).count
    @resolved_tickets = Ticket.where(status: 'RESOLVED').count

    @campaigns = BpoCampaign.all.order(createdAt: :desc)
    @new_campaign = BpoCampaign.new
  end

  def show
    authorize @campaign
    @agents = @campaign.bpo_agents.includes(:call_logs)
    @tickets = @campaign.tickets.order(createdAt: :desc)
    @call_logs = @campaign.call_logs.order(createdAt: :desc).limit(100)
    
    @employees = Employee.includes(:user) # For assigning new agent modal
    @new_ticket = Ticket.new
  end

  def create
    @campaign = BpoCampaign.new(campaign_params)
    @campaign.client ||= "Default Client"
    @campaign.slaTarget ||= 24.0
    @campaign.startDate ||= Time.now
    authorize @campaign
    
    if @campaign.save
      redirect_to bpo_campaigns_path, notice: "BPO Campaign created successfully."
    else
      redirect_to bpo_campaigns_path, alert: "Failed to create campaign: #{@campaign.errors.full_messages.join(', ')}"
    end
  end

  private

  def set_campaign
    @campaign = BpoCampaign.find(params[:id])
  end

  def campaign_params
    params.require(:bpo_campaign).permit(:name, :client, :slaTarget, :startDate, :isActive, :endDate, :type)
  end
end
