class VideosController < ApplicationController
  def index
    videos = Video.order(upload_date: :desc)
    render Views::Videos::IndexView.new(videos:)
  end

  def show
    video = Video.find(params[:id])
    render Views::Videos::ShowView.new(video:)
  end
end
