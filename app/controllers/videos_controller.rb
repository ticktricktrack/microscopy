class VideosController < ApplicationController
  def index
    videos = Video.includes(:critters).order(upload_date: :desc)
    render Views::Videos::IndexView.new(videos:, new_video: Video.new)
  end

  def show
    video = Video.includes(:critter_videos).find(params[:id])
    render Views::Videos::ShowView.new(video:, all_critters: Critter.with_attached_photos.order(:name))
  end

  def create
    video = Video.new(video_params)
    if video.save
      redirect_to videos_path, status: :see_other
    else
      videos = Video.includes(:critters).order(upload_date: :desc)
      render Views::Videos::IndexView.new(videos:, new_video: video, form_open: true),
             status: :unprocessable_entity
    end
  end

  private

  def video_params
    params.require(:video).permit(:title, :description, :youtube_link, :preview_image, :reddit_link, :upload_date)
  end
end
