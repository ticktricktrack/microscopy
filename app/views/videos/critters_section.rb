class Views::Videos::CrittersSection < Views::Base
  CHECK_ICON = <<~SVG.freeze
    <svg class="w-3 h-3 text-primary-foreground" fill="none" stroke="currentColor" viewBox="0 0 24 24">
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="3" d="M5 13l4 4L19 7"/>
    </svg>
  SVG

  PLACEHOLDER_ICON = <<~SVG.freeze
    <svg class="w-8 h-8 text-muted-foreground/30" fill="none" stroke="currentColor" viewBox="0 0 24 24">
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
        d="M9.75 3.104v5.714a2.25 2.25 0 01-.659 1.591L5 14.5M9.75 3.104c-.251.023-.501.05-.75.082m.75-.082a24.301 24.301 0 014.5 0m0 0v5.714a2.25 2.25 0 001.5 2.122m-1.5-2.122A24.096 24.096 0 0112 12.5m0 0c-1.015 0-2.033.06-3.037.178M12 12.5a24.096 24.096 0 013.037.178M5 14.5l2.963 3.166A24.097 24.097 0 0112 18.5"/>
    </svg>
  SVG

  def initialize(video:, all_critters: [])
    @video = video
    @all_critters = all_critters
    @critter_videos_map = video.critter_videos.index_by(&:critter_id)
  end

  def view_template
    turbo_frame_tag "video-critters-#{@video.id}" do
      if @all_critters.empty?
        p(class: "text-sm text-muted-foreground italic") do
          plain "No critters exist yet. "
          a(href: critters_path, class: "underline hover:text-foreground") { "Add some on the Critters page." }
        end
      else
        div(class: "grid grid-cols-3 sm:grid-cols-4 md:grid-cols-5 gap-3") do
          @all_critters.each { |critter| critter_tile(critter) }
        end
      end
    end
  end

  private

  def critter_tile(critter)
    tagged = @critter_videos_map.key?(critter.id)

    if tagged
      cv = @critter_videos_map[critter.id]
      form_with(url: video_video_critter_path(@video, cv), method: :delete) do |_f|
        tile_button(critter, tagged: true)
      end
    else
      form_with(url: video_video_critters_path(@video), method: :post) do |_f|
        input(type: "hidden", name: "critter_id", value: critter.id)
        tile_button(critter, tagged: false)
      end
    end
  end

  def tile_button(critter, tagged:)
    button(type: "submit",
           class: "w-full text-left focus:outline-none focus-visible:ring-2 focus-visible:ring-ring rounded-lg group/tile cursor-pointer") do
      div(class: [
        "rounded-lg border-2 overflow-hidden transition-all duration-150",
        tagged ? "border-primary shadow-sm" : "border-border hover:border-primary/50 hover:shadow-sm"
      ]) do
        div(class: "relative aspect-square overflow-hidden bg-muted") do
          if (photo = critter.photos.first)
            img(src: url_for(photo), alt: critter.name,
                class: "w-full h-full object-cover transition-transform duration-200 group-hover/tile:scale-105")
          else
            div(class: "w-full h-full flex items-center justify-center") do
              raw safe(PLACEHOLDER_ICON)
            end
          end

          if tagged
            div(class: "absolute inset-0 bg-primary/10")
            div(class: "absolute top-1.5 right-1.5 w-5 h-5 rounded-full bg-primary flex items-center justify-center shadow") do
              raw safe(CHECK_ICON)
            end
          end
        end

        div(class: "px-2 py-1.5") do
          p(class: ["text-xs font-medium truncate leading-tight",
                    tagged ? "text-primary" : "text-foreground"]) { critter.name }
          if critter.latin_name.present?
            p(class: "text-xs text-muted-foreground italic truncate leading-tight mt-0.5") { critter.latin_name }
          end
        end
      end
    end
  end
end
