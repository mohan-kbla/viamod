class OrganizationsController < ApplicationController
  before_action :set_organization

  def show
    authorize @organization
  end

  def edit
    authorize @organization
  end

  def update
    authorize @organization
    if @organization.update(organization_params)
      redirect_to organization_path(@organization), notice: "Organization profile updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_organization
    @organization = Organization.first || Organization.create!(
      name: "VIAMOD Technologies",
      industry: "Technology & BPO Services",
      website: "https://viamod.com",
      city: "Mumbai",
      state: "Maharashtra",
      country: "India"
    )
  end

  def organization_params
    params.require(:organization).permit(:name, :industry, :website, :city, :state, :country)
  end
end
