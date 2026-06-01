class CrittersController < ApplicationController
  def index
    critters = Critter.order(:name)
    render Views::Critters::IndexView.new(critters:, new_critter: Critter.new)
  end

  def show
    critter = Critter.includes(:critter_links).find(params[:id])
    render Views::Critters::ShowView.new(critter:)
  end

  def create
    critter = Critter.new(critter_params)
    if critter.save
      redirect_to critters_path, status: :see_other
    else
      critters = Critter.order(:name)
      render Views::Critters::IndexView.new(critters:, new_critter: critter, form_open: true),
             status: :unprocessable_entity
    end
  end

  def upload_photos
    critter = Critter.find(params[:id])
    critter.photos.attach(params[:photos]) if params[:photos].present?
    redirect_to critter, status: :see_other
  end

  private

  def critter_params
    params.require(:critter).permit(:name, :latin_name, :description)
  end
end
