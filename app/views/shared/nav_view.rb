class Views::Shared::NavView < Views::Base
  include Phlex::Rails::Helpers::CurrentPage

  def view_template
    nav(class: "fixed top-0 left-0 right-0 z-50 h-14 bg-background/80 backdrop-blur-sm border-b border-border") do
      div(class: "container mx-auto px-5 h-full flex items-center justify-between") do
        brand
        nav_links
      end
    end
  end

  private

  def brand
    a(href: root_path, class: "flex items-center gap-2 font-semibold text-foreground hover:text-primary transition-colors") do
      raw safe(MICROSCOPE_ICON)
      span { "Microscopy" }
    end
  end

  def nav_links
    div(class: "flex items-center gap-1") do
      nav_link(videos_path, "Videos")
      nav_link(critters_path, "Critters")
      nav_link(microscope_path, "Microscope")
      nav_link(about_path, "About")
    end
  end

  def nav_link(href, label)
    active = current_page?(href)
    a(href:, class: [
      "px-3 py-1.5 rounded-md text-sm font-medium transition-colors",
      active ? "bg-accent text-accent-foreground" : "text-muted-foreground hover:text-foreground hover:bg-accent/50"
    ]) { label }
  end

  MICROSCOPE_ICON = <<~SVG.freeze
    <svg class="w-5 h-5 text-primary" fill="none" stroke="currentColor" viewBox="0 0 24 24">
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.75"
        d="M9.5 3.5h5M12 3.5v3m0 0l-2 3.5M12 6.5l2 3.5M7 13.5a5 5 0 1 0 10 0 5 5 0 0 0-10 0zM12 21v-4" />
    </svg>
  SVG
end
