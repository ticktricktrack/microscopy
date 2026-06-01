class VideoCrittersController < ApplicationController
  def create
    video = Video.find(params[:video_id])
    critter = Critter.find(params[:critter_id])
    video.critters << critter unless video.critters.include?(critter)
    render Views::Videos::CrittersSection.new(video: video.reload, all_critters: Critter.order(:name))
  end

  def destroy
    video_critter = CritterVideo.find(params[:id])
    video = video_critter.video
    video_critter.destroy
    render Views::Videos::CrittersSection.new(video: video.reload, all_critters: Critter.order(:name))
  end
end
