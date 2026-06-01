class Views::Videos::ShowView < Views::Base
  YOUTUBE_ICON = <<~SVG.freeze
    <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 24 24">
      <path d="M23.498 6.186a3.016 3.016 0 00-2.122-2.136C19.505 3.545 12 3.545 12 3.545s-7.505 0-9.377.505A3.017 3.017 0 00.502 6.186C0 8.07 0 12 0 12s0 3.93.502 5.814a3.016 3.016 0 002.122 2.136c1.871.505 9.376.505 9.376.505s7.505 0 9.377-.505a3.015 3.015 0 002.122-2.136C24 15.93 24 12 24 12s0-3.93-.502-5.814zM9.545 15.568V8.432L15.818 12l-6.273 3.568z"/>
    </svg>
  SVG

  REDDIT_ICON = <<~SVG.freeze
    <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 24 24">
      <path d="M12 0A12 12 0 0 0 0 12a12 12 0 0 0 12 12 12 12 0 0 0 12-12A12 12 0 0 0 12 0zm5.01 4.744c.688 0 1.25.561 1.25 1.249a1.25 1.25 0 0 1-2.498.056l-2.597-.547-.8 3.747c1.824.07 3.48.632 4.674 1.488.308-.309.73-.491 1.207-.491.968 0 1.754.786 1.754 1.754 0 .716-.435 1.333-1.01 1.614a3.111 3.111 0 0 1 .042.52c0 2.694-3.13 4.87-7.004 4.87-3.874 0-7.004-2.176-7.004-4.87 0-.183.015-.366.043-.534A1.748 1.748 0 0 1 4.028 12c0-.968.786-1.754 1.754-1.754.463 0 .898.196 1.207.49 1.207-.883 2.878-1.43 4.744-1.487l.885-4.182a.342.342 0 0 1 .14-.197.35.35 0 0 1 .238-.042l2.906.617a1.214 1.214 0 0 1 1.108-.701zM9.25 12C8.561 12 8 12.562 8 13.25c0 .687.561 1.248 1.25 1.248.687 0 1.248-.561 1.248-1.249 0-.688-.561-1.249-1.249-1.249zm5.5 0c-.687 0-1.248.561-1.248 1.25 0 .687.561 1.248 1.249 1.248.688 0 1.249-.561 1.249-1.249 0-.687-.562-1.249-1.25-1.249zm-5.466 3.99a.327.327 0 0 0-.231.094.33.33 0 0 0 0 .463c.842.842 2.484.913 2.961.913.477 0 2.105-.056 2.961-.913a.361.361 0 0 0 .029-.463.33.33 0 0 0-.464 0c-.547.533-1.684.73-2.512.73-.828 0-1.979-.196-2.512-.73a.326.326 0 0 0-.232-.095z"/>
    </svg>
  SVG

  def initialize(video:, all_critters: [])
    @video = video
    @all_critters = all_critters
  end

  def view_template
    embed_id = youtube_embed_id(@video.youtube_link)
    content_for(:title, "#{@video.title} – Microscopy")

    div(class: "w-full max-w-4xl mx-auto space-y-8") do
      a(href: videos_path, class: "text-sm text-blue-600 hover:underline") { "← All Videos" }

      h1(class: "mt-4 text-3xl font-bold text-gray-900") { @video.title }

      if @video.upload_date.present?
        p(class: "mt-1 text-sm text-gray-500") { @video.upload_date.strftime("%B %-d, %Y") }
      end

      if embed_id.present?
        div(class: "mt-6 aspect-video w-full rounded-xl overflow-hidden shadow-lg") do
          iframe(
            src: "https://www.youtube.com/embed/#{embed_id}",
            title: @video.title,
            class: "w-full h-full",
            frameborder: "0",
            allow: "accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share",
            allowfullscreen: true
          )
        end
      elsif @video.preview_image.present?
        div(class: "mt-6") do
          img(src: @video.preview_image, alt: @video.title, class: "w-full rounded-xl shadow-lg object-cover max-h-96")
        end
      end

      if @video.description.present?
        div(class: "mt-6") do
          h2(class: "text-lg font-semibold text-gray-800 mb-2") { "Description" }
          p(class: "text-gray-700 leading-relaxed whitespace-pre-wrap") { @video.description }
        end
      end

      div(class: "flex flex-wrap gap-3") do
        if @video.youtube_link.present?
          a(href: @video.youtube_link, target: "_blank", rel: "noopener noreferrer",
            class: "inline-flex items-center gap-2 px-4 py-2 bg-red-600 text-white rounded-lg text-sm font-medium hover:bg-red-700 transition-colors") do
            raw safe(YOUTUBE_ICON)
            span { "Watch on YouTube" }
          end
        end

        if @video.reddit_link.present?
          a(href: @video.reddit_link, target: "_blank", rel: "noopener noreferrer",
            class: "inline-flex items-center gap-2 px-4 py-2 bg-orange-500 text-white rounded-lg text-sm font-medium hover:bg-orange-600 transition-colors") do
            raw safe(REDDIT_ICON)
            span { "View on Reddit" }
          end
        end
      end

      div do
        Heading(level: 2, size: "xl", class: "mb-4") { "Critters Featured" }
        Card(class: "p-5") do
          render Views::Videos::CrittersSection.new(video: @video, all_critters: @all_critters)
        end
      end
    end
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
end
