class CritterLinksController < ApplicationController
  def create
    critter = Critter.find(params[:critter_id])
    link = critter.critter_links.build(link_params)
    if link.save
      render Views::Critters::LinksSection.new(critter: critter.reload, new_link: CritterLink.new)
    else
      render Views::Critters::LinksSection.new(critter:, new_link: link),
             status: :unprocessable_entity
    end
  end

  def destroy
    link = CritterLink.find(params[:id])
    critter = link.critter
    link.destroy
    render Views::Critters::LinksSection.new(critter: critter.reload, new_link: CritterLink.new)
  end

  private

  def link_params
    params.require(:critter_link).permit(:url, :label)
  end
end
