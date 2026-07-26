class TicketsController < ApplicationController
  def create
    @campaign = BpoCampaign.find(params[:bpo_campaign_id])
    @ticket = Ticket.new(ticket_params)
    @ticket.campaignId = @campaign.id
    @ticket.status = 'OPEN'
    authorize @ticket

    if @ticket.save
      redirect_to bpo_campaign_path(@campaign), notice: "Support ticket registered successfully."
    else
      redirect_to bpo_campaign_path(@campaign), alert: "Failed to register ticket: #{@ticket.errors.full_messages.join(', ')}"
    end
  end

  def update_status
    @ticket = Ticket.find(params[:id])
    authorize @ticket
    
    status = params[:status]
    updates = { status: status }
    updates[:resolvedAt] = Time.now if status == 'RESOLVED'

    if @ticket.update(updates)
      redirect_to bpo_campaign_path(@ticket.campaignId), notice: "Ticket status updated to #{status}."
    else
      redirect_to bpo_campaign_path(@ticket.campaignId), alert: "Failed to update ticket status."
    end
  end

  private

  def ticket_params
    params.require(:ticket).permit(:subject, :description, :priority, :assigneeId, :category)
  end
end
