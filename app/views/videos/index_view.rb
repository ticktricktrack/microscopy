class Views::Videos::IndexView < Views::Base
  PLACEHOLDER_ICON = <<~SVG.freeze
    <svg class="w-12 h-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M14.752 11.168l-3.197-2.132A1 1 0 0010 9.87v4.263a1 1 0 001.555.832l3.197-2.132a1 1 0 000-1.664z" />
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
    </svg>
  SVG

  def initialize(videos:, new_video: Video.new, form_open: false)
    @videos = videos
    @new_video = new_video
    @form_open = form_open
  end

  def view_template
    content_for(:title, "Videos – Microscopy")

    div(class: "w-full") do
      Collapsible(open: @form_open) do
        page_header
        CollapsibleContent() do
          Card(class: "mt-4 p-6") do
            render Views::Videos::FormView.new(video: @new_video)
          end
        end
      end

      Separator(class: "my-6")

      if @videos.any?
        div(class: "grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6") do
          @videos.each { |video| video_card(video) }
        end
      else
        div(class: "flex flex-col items-center justify-center py-24 gap-3") do
          raw safe(PLACEHOLDER_ICON)
          Text(weight: "muted") { "No videos yet." }
        end
      end
    end
  end

  private

  def page_header
    div(class: "flex items-center justify-between") do
      div do
        Heading(level: 1) { "Videos" }
        Text(as: "p", size: "2", weight: "muted", class: "mt-1") { "Microscopy videos from the community" }
      end
      div(class: "flex items-center gap-3") do
        Badge(variant: :primary) { "#{@videos.size} #{"video".pluralize(@videos.size)}" }
        CollapsibleTrigger() do
          Button(variant: :outline, size: :sm) { "+ Add Video" }
        end
      end
    end
  end

  def video_card(video)
    a(href: video_path(video), class: "group block") do
      Card(class: "overflow-hidden hover:shadow-md transition-all duration-200 h-full") do
        div(class: "relative overflow-hidden") do
          if video.preview_image.present?
            img(src: video.preview_image, alt: video.title,
                class: "w-full h-48 object-cover group-hover:scale-105 transition-transform duration-300")
          else
            div(class: "w-full h-48 bg-muted flex items-center justify-center") do
              raw safe(PLACEHOLDER_ICON)
            end
          end
        end

        CardHeader() do
          CardTitle(class: "line-clamp-2 group-hover:text-primary transition-colors") { video.title }
          if video.upload_date.present?
            div(class: "pt-1") do
              Badge(variant: :outline, size: :sm) { video.upload_date.strftime("%B %-d, %Y") }
            end
          end
          if video.critters.any?
            div(class: "flex flex-wrap gap-1 pt-2") do
              video.critters.each do |critter|
                span(class: "inline-block px-2 py-0.5 rounded-full bg-muted text-xs font-medium text-muted-foreground") { critter.name }
              end
            end
          end
        end
      end
    end
  end
end
