class Views::Critters::ShowView < Views::Base
  ARROW_ICON = <<~SVG.freeze
    <svg class="w-4 h-4 text-muted-foreground group-hover:text-primary transition-colors flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"/>
    </svg>
  SVG

  def initialize(critter:)
    @critter = critter
  end

  def view_template
    content_for(:title, "#{@critter.name} – Microscopy")

    div(class: "w-full max-w-4xl mx-auto space-y-8") do
      header_section
      photos_section
      videos_section
      links_section
    end
  end

  private

  def header_section
    div do
      a(href: critters_path,
        class: "inline-flex items-center gap-1 text-sm text-muted-foreground hover:text-foreground mb-4 transition-colors") do
        plain "← All Critters"
      end

      div(class: "flex items-start justify-between gap-4") do
        div do
          h1(class: "text-3xl font-bold text-foreground") { @critter.name }
          if @critter.latin_name.present?
            p(class: "text-lg text-muted-foreground italic mt-1") { @critter.latin_name }
          end
        end
        Badge(variant: :outline) { "#{@critter.photos.count} #{"photo".pluralize(@critter.photos.count)}" }
      end

      if @critter.description.present?
        Separator(class: "my-4")
        p(class: "text-foreground leading-relaxed whitespace-pre-wrap") { @critter.description }
      end
    end
  end

  def photos_section
    div do
      div(class: "flex items-center justify-between mb-4") do
        Heading(level: 2, size: "xl") { "Photos" }
      end

      if @critter.photos.any?
        div(class: "grid grid-cols-2 sm:grid-cols-3 gap-3 mb-5") do
          @critter.photos.each do |photo|
            div(class: "relative group") do
              img(src: url_for(photo), alt: @critter.name,
                  class: "w-full h-40 object-cover rounded-lg border border-border")
            end
          end
        end
      else
        div(class: "flex items-center justify-center h-28 bg-muted rounded-lg mb-5") do
          p(class: "text-sm text-muted-foreground") { "No photos yet. Upload below." }
        end
      end

      Card(class: "p-4") do
        form_with(url: upload_photos_critter_path(@critter), multipart: true, class: "flex items-end gap-3 flex-wrap") do |_f|
          FormField(class: "flex-1 min-w-48") do
            FormFieldLabel(for: "photos_input") { "Upload Photos" }
            input(type: "file", name: "photos[]", id: "photos_input",
                  multiple: true, accept: "image/*",
                  class: "flex h-9 w-full rounded-md border bg-background px-3 py-1 text-sm border-border file:border-0 file:bg-transparent file:text-sm file:font-medium cursor-pointer")
          end
          Button(type: :submit, variant: :primary, size: :sm) { "Upload" }
        end
      end
    end
  end

  def videos_section
    videos = @critter.videos.order(upload_date: :desc)
    div do
      Heading(level: 2, size: "xl", class: "mb-4") { "Featured In" }
      if videos.any?
        div(class: "flex flex-col gap-2") do
          videos.each do |video|
            a(href: video_path(video), class: "group block") do
              Card(class: "p-4 hover:shadow-md transition-all duration-200") do
                div(class: "flex items-center justify-between gap-3") do
                  div(class: "flex-1 min-w-0") do
                    p(class: "font-medium text-foreground group-hover:text-primary transition-colors truncate") { video.title }
                    if video.upload_date.present?
                      p(class: "text-xs text-muted-foreground mt-0.5") { video.upload_date.strftime("%B %-d, %Y") }
                    end
                  end
                  raw safe(ARROW_ICON)
                end
              end
            end
          end
        end
      else
        p(class: "text-sm text-muted-foreground italic") { "This critter hasn't been featured in any videos yet." }
      end
    end
  end

  def links_section
    div do
      Heading(level: 2, size: "xl", class: "mb-4") { "External Links" }
      Card(class: "p-5") do
        render Views::Critters::LinksSection.new(critter: @critter)
      end
    end
  end
end
