class Views::Critters::LinksSection < Views::Base
  EXTERNAL_LINK_ICON = <<~SVG.freeze
    <svg class="w-4 h-4 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
        d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14"/>
    </svg>
  SVG

  def initialize(critter:, new_link: CritterLink.new)
    @critter = critter
    @new_link = new_link
  end

  def view_template
    turbo_frame_tag "critter-links-#{@critter.id}" do
      div(class: "space-y-4") do
        existing_links
        add_link_form
      end
    end
  end

  private

  def existing_links
    if @critter.critter_links.any?
      div(class: "flex flex-col gap-2") do
        @critter.critter_links.each { |link| link_row(link) }
      end
    else
      p(class: "text-sm text-muted-foreground italic") { "No external links yet." }
    end
  end

  def link_row(link)
    div(class: "flex items-center justify-between gap-3 p-3 rounded-lg bg-muted/50") do
      a(href: link.url, target: "_blank", rel: "noopener noreferrer",
        class: "flex items-center gap-2 text-sm text-primary hover:underline min-w-0") do
        raw safe(EXTERNAL_LINK_ICON)
        span(class: "truncate font-medium") { link.label }
        span(class: "text-muted-foreground truncate hidden sm:block") { link.url }
      end
      button_to critter_critter_link_path(@critter, link), method: :delete,
                class: "text-xs text-muted-foreground hover:text-destructive transition-colors flex-shrink-0",
                form: { data: { turbo_frame: "critter-links-#{@critter.id}" } } do
        plain "Remove"
      end
    end
  end

  def add_link_form
    div(class: "pt-2") do
      Separator(class: "mb-4")
      p(class: "text-sm font-medium mb-3") { "Add a link" }
      form_with(model: @new_link, url: critter_critter_links_path(@critter), class: "space-y-3") do |_f|
        div(class: "grid grid-cols-1 sm:grid-cols-2 gap-3") do
          link_field(:label, "Label") do
            Input(type: :text, name: "critter_link[label]", id: "critter_link_label",
                  value: @new_link.label.to_s, placeholder: "e.g. Wikipedia", required: true)
          end

          link_field(:url, "URL") do
            Input(type: :url, name: "critter_link[url]", id: "critter_link_url",
                  value: @new_link.url.to_s, placeholder: "https://...", required: true)
          end
        end

        Button(type: :submit, variant: :outline, size: :sm) { "+ Add Link" }
      end
    end
  end

  def link_field(attr, label_text)
    FormField() do
      FormFieldLabel(for: "critter_link_#{attr}") { label_text }
      yield
      FormFieldError() { @new_link.errors[attr].first.to_s }
    end
  end
end
