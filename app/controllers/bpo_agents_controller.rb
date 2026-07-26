class BpoAgentsController < ApplicationController
  def create
    @campaign = BPOCampaign.find(params[:bpo_campaign_id])
    
    # Check if employee is already an agent in this campaign
    existing = BPOAgent.find_by(campaignId: @campaign.id, employeeId: params[:employeeId])
    if existing
      redirect_to bpo_campaign_path(@campaign), alert: "This employee is already assigned to this campaign."
      return
    end

    @agent = BPOAgent.new(
      campaignId: @campaign.id,
      employeeId: params[:employeeId],
      qualityScore: params[:qualityScore] || 5.0
    )
    authorize @agent

    if @agent.save
      redirect_to bpo_campaign_path(@campaign), notice: "Agent assigned to campaign successfully."
    else
      redirect_to bpo_campaign_path(@campaign), alert: "Failed to assign agent: #{@agent.errors.full_messages.join(', ')}"
    end
  end
end
