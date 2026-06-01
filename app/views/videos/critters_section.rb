class Views::Videos::CrittersSection < Views::Base
  def initialize(video:, all_critters: [])
    @video = video
    @all_critters = all_critters
  end

  def view_template
    turbo_frame_tag "video-critters-#{@video.id}" do
      div(class: "space-y-4") do
        associated_critters
        add_critter_form
      end
    end
  end

  private

  def associated_critters
    if @video.critters.any?
      div(class: "flex flex-wrap gap-2") do
        @video.critters.each { |critter| critter_tag(critter) }
      end
    else
      p(class: "text-sm text-muted-foreground italic") { "No critters tagged yet." }
    end
  end

  def critter_tag(critter)
    div(class: "inline-flex items-center gap-1.5 pl-3 pr-1 py-1 rounded-full bg-muted text-sm font-medium") do
      a(href: critter_path(critter), class: "hover:text-primary transition-colors") { critter.name }
      if critter.latin_name.present?
        span(class: "text-muted-foreground text-xs italic") { "(#{critter.latin_name})" }
      end
      button_to video_video_critter_path(@video, critter_video_for(critter)), method: :delete,
                class: "ml-1 p-0.5 rounded-full text-muted-foreground hover:text-destructive hover:bg-destructive/10 transition-colors",
                title: "Remove",
                form: { data: { turbo_frame: "video-critters-#{@video.id}" } } do
        raw safe(REMOVE_ICON)
      end
    end
  end

  def add_critter_form
    available = @all_critters.reject { |c| @video.critter_ids.include?(c.id) }
    return if available.empty?

    div(class: "pt-2") do
      Separator(class: "mb-4")
      form_with(url: video_video_critters_path(@video), class: "flex items-end gap-3 flex-wrap") do |_f|
        FormField(class: "flex-1 min-w-40") do
          FormFieldLabel(for: "critter_id_select") { "Tag a critter" }
          select(name: "critter_id", id: "critter_id_select",
                 class: "flex h-9 w-full rounded-md border bg-background px-3 py-1 text-sm border-border focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring/50") do
            available.each do |critter|
              option(value: critter.id) { critter.latin_name.present? ? "#{critter.name} (#{critter.latin_name})" : critter.name }
            end
          end
        end
        Button(type: :submit, variant: :outline, size: :sm) { "+ Tag" }
      end
    end
  end

  def critter_video_for(critter)
    @video.critter_videos.find { |cv| cv.critter_id == critter.id }
  end

  REMOVE_ICON = <<~SVG.freeze
    <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M6 18L18 6M6 6l12 12"/>
    </svg>
  SVG
end
