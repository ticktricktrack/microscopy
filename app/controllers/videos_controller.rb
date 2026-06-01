class VideosController < ApplicationController
  def index
    @videos = Video.order(upload_date: :desc)
  end

  def show
    @video = Video.find(params[:id])
  end

  private

  def youtube_embed_id(url)
    return nil if url.blank?
    uri = URI.parse(url)
    if uri.host&.include?("youtu.be")
      uri.path.delete_prefix("/")
    elsif uri.host&.include?("youtube.com")
      params = URI.decode_www_form(uri.query.to_s).to_h
      params["v"]
    end
  rescue URI::InvalidURIError
    nil
  end
  helper_method :youtube_embed_id
end
