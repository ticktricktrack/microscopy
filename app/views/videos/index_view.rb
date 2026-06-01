class Views::Videos::IndexView < Views::Base
  PLACEHOLDER_ICON = <<~SVG.freeze
    <svg class="w-12 h-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M14.752 11.168l-3.197-2.132A1 1 0 0010 9.87v4.263a1 1 0 001.555.832l3.197-2.132a1 1 0 000-1.664z" />
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
    </svg>
  SVG

  def initialize(videos:)
    @videos = videos
  end

  def view_template
    content_for(:title, "Videos – Microscopy")

    div(class: "w-full") do
      div(class: "flex items-center justify-between mb-8") do
        h1(class: "text-3xl font-bold text-gray-900") { "Videos" }
      end

      if @videos.any?
        div(class: "grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6") do
          @videos.each { |video| video_card(video) }
        end
      else
        p(class: "text-gray-500 text-center py-16") { "No videos yet." }
      end
    end
  end

  private

  def video_card(video)
    a(href: video_path(video), class: "group block bg-white rounded-xl shadow hover:shadow-md transition-shadow overflow-hidden") do
      if video.preview_image.present?
        img(src: video.preview_image, alt: video.title, class: "w-full h-48 object-cover group-hover:opacity-90 transition-opacity")
      else
        div(class: "w-full h-48 bg-gray-200 flex items-center justify-center") do
          raw safe(PLACEHOLDER_ICON)
        end
      end

      div(class: "p-4") do
        h2(class: "text-lg font-semibold text-gray-900 group-hover:text-blue-600 transition-colors line-clamp-2") { video.title }
        if video.upload_date.present?
          p(class: "mt-1 text-sm text-gray-500") { video.upload_date.strftime("%B %-d, %Y") }
        end
      end
    end
  end
end
