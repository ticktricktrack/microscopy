class Views::Critters::IndexView < Views::Base
  def initialize(critters:, new_critter: Critter.new, form_open: false)
    @critters = critters
    @new_critter = new_critter
    @form_open = form_open
  end

  def view_template
    content_for(:title, "Critters – Microscopy")

    div(class: "w-full") do
      Collapsible(open: @form_open) do
        page_header
        CollapsibleContent() do
          Card(class: "mt-4 p-6") do
            render Views::Critters::FormView.new(critter: @new_critter)
          end
        end
      end

      Separator(class: "my-6")

      if @critters.any?
        div(class: "grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6") do
          @critters.each { |critter| critter_card(critter) }
        end
      else
        div(class: "flex flex-col items-center justify-center py-24 gap-3") do
          raw safe(EMPTY_ICON)
          Text(weight: "muted") { "No critters yet." }
        end
      end
    end
  end

  private

  def page_header
    div(class: "flex items-center justify-between") do
      div do
        Heading(level: 1) { "Critters" }
        Text(as: "p", size: "2", weight: "muted", class: "mt-1") { "Microscopic organisms observed under the lens" }
      end
      div(class: "flex items-center gap-3") do
        Badge(variant: :primary) { "#{@critters.size} #{"critter".pluralize(@critters.size)}" }
        CollapsibleTrigger() do
          Button(variant: :outline, size: :sm) { "+ Add Critter" }
        end
      end
    end
  end

  def critter_card(critter)
    a(href: critter_path(critter), class: "group block") do
      Card(class: "overflow-hidden hover:shadow-md transition-all duration-200 h-full") do
        div(class: "relative overflow-hidden") do
          if (photo = critter.photos.first)
            img(src: url_for(photo), alt: critter.name,
                class: "w-full h-48 object-cover group-hover:scale-105 transition-transform duration-300")
          else
            div(class: "w-full h-48 bg-muted flex items-center justify-center") do
              raw safe(EMPTY_ICON)
            end
          end
        end

        CardHeader() do
          div(class: "flex items-start justify-between gap-2") do
            div(class: "flex-1 min-w-0") do
              CardTitle(class: "line-clamp-2 group-hover:text-primary transition-colors") { critter.name }
              if critter.latin_name.present?
                p(class: "text-sm text-muted-foreground italic mt-0.5 line-clamp-1") { critter.latin_name }
              end
            end
            Badge(variant: :outline, size: :sm) { "#{critter.photos.count} #{"photo".pluralize(critter.photos.count)}" }
          end
          if critter.description.present?
            p(class: "text-sm text-muted-foreground mt-2 line-clamp-2") { critter.description }
          end
        end
      end
    end
  end

  EMPTY_ICON = <<~SVG.freeze
    <svg class="w-12 h-12 text-muted-foreground/40" fill="none" stroke="currentColor" viewBox="0 0 24 24">
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
        d="M9.75 3.104v5.714a2.25 2.25 0 01-.659 1.591L5 14.5M9.75 3.104c-.251.023-.501.05-.75.082m.75-.082a24.301 24.301 0 014.5 0m0 0v5.714a2.25 2.25 0 001.5 2.122m-1.5-2.122A24.096 24.096 0 0112 12.5m0 0c-1.015 0-2.033.06-3.037.178M12 12.5a24.096 24.096 0 013.037.178M5 14.5l2.963 3.166A24.097 24.097 0 0112 18.5c1.702 0 3.337-.35 4.821-.973"/>
    </svg>
  SVG
end
