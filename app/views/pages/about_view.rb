class Views::Pages::AboutView < Views::Base
  YOUTUBE_URL = "https://www.youtube.com/@yourchannel".freeze
  REDDIT_URL = "https://www.reddit.com/user/yourhandle".freeze
  INATURALIST_URL = "https://www.inaturalist.org/people/yourhandle".freeze

  YOUTUBE_ICON = <<~SVG.freeze
    <svg class="w-6 h-6" fill="currentColor" viewBox="0 0 24 24">
      <path d="M23.498 6.186a3.016 3.016 0 00-2.122-2.136C19.505 3.545 12 3.545 12 3.545s-7.505 0-9.377.505A3.017 3.017 0 00.502 6.186C0 8.07 0 12 0 12s0 3.93.502 5.814a3.016 3.016 0 002.122 2.136c1.871.505 9.376.505 9.376.505s7.505 0 9.377-.505a3.015 3.015 0 002.122-2.136C24 15.93 24 12 24 12s0-3.93-.502-5.814zM9.545 15.568V8.432L15.818 12l-6.273 3.568z"/>
    </svg>
  SVG

  REDDIT_ICON = <<~SVG.freeze
    <svg class="w-6 h-6" fill="currentColor" viewBox="0 0 24 24">
      <path d="M12 0A12 12 0 0 0 0 12a12 12 0 0 0 12 12 12 12 0 0 0 12-12A12 12 0 0 0 12 0zm5.01 4.744c.688 0 1.25.561 1.25 1.249a1.25 1.25 0 0 1-2.498.056l-2.597-.547-.8 3.747c1.824.07 3.48.632 4.674 1.488.308-.309.73-.491 1.207-.491.968 0 1.754.786 1.754 1.754 0 .716-.435 1.333-1.01 1.614a3.111 3.111 0 0 1 .042.52c0 2.694-3.13 4.87-7.004 4.87-3.874 0-7.004-2.176-7.004-4.87 0-.183.015-.366.043-.534A1.748 1.748 0 0 1 4.028 12c0-.968.786-1.754 1.754-1.754.463 0 .898.196 1.207.49 1.207-.883 2.878-1.43 4.744-1.487l.885-4.182a.342.342 0 0 1 .14-.197.35.35 0 0 1 .238-.042l2.906.617a1.214 1.214 0 0 1 1.108-.701zM9.25 12C8.561 12 8 12.562 8 13.25c0 .687.561 1.248 1.25 1.248.687 0 1.248-.561 1.248-1.249 0-.688-.561-1.249-1.249-1.249zm5.5 0c-.687 0-1.248.561-1.248 1.25 0 .687.561 1.248 1.249 1.248.688 0 1.249-.561 1.249-1.249 0-.687-.562-1.249-1.25-1.249zm-5.466 3.99a.327.327 0 0 0-.231.094.33.33 0 0 0 0 .463c.842.842 2.484.913 2.961.913.477 0 2.105-.056 2.961-.913a.361.361 0 0 0 .029-.463.33.33 0 0 0-.464 0c-.547.533-1.684.73-2.512.73-.828 0-1.979-.196-2.512-.73a.326.326 0 0 0-.232-.095z"/>
    </svg>
  SVG

  INATURALIST_ICON = <<~SVG.freeze
    <svg class="w-6 h-6" fill="currentColor" viewBox="0 0 24 24">
      <circle cx="12" cy="8" r="3.5"/>
      <path d="M12 13c-4.5 0-8 2.24-8 5v1h16v-1c0-2.76-3.5-5-8-5z"/>
      <path d="M5 6.5C5 4.57 6.57 3 8.5 3S12 4.57 12 6.5 10.43 10 8.5 10 5 8.43 5 6.5z" opacity="0.4"/>
    </svg>
  SVG

  def view_template
    content_for(:title, "About – Microscopy")

    div(class: "w-full max-w-2xl mx-auto") do
      div(class: "mb-8") do
        Heading(level: 1) { "About" }
        Text(as: "p", size: "2", weight: "muted", class: "mt-1") { "Amateur microscopist sharing the unseen world." }
      end

      Separator(class: "mb-8")

      div(class: "flex flex-col gap-4") do
        profile_link(
          href: YOUTUBE_URL,
          icon: YOUTUBE_ICON,
          name: "YouTube",
          description: "Watch my microscopy videos",
          color_class: "text-red-600"
        )

        profile_link(
          href: REDDIT_URL,
          icon: REDDIT_ICON,
          name: "Reddit",
          description: "Posts and discussions on r/microscopy",
          color_class: "text-orange-500"
        )

        profile_link(
          href: INATURALIST_URL,
          icon: INATURALIST_ICON,
          name: "iNaturalist",
          description: "Nature observations and species identifications",
          color_class: "text-green-600"
        )
      end
    end
  end

  private

  def profile_link(href:, icon:, name:, description:, color_class:)
    a(href:, target: "_blank", rel: "noopener noreferrer", class: "group block") do
      Card(class: "p-5 hover:shadow-md transition-all duration-200") do
        div(class: "flex items-center gap-4") do
          div(class: "#{color_class} flex-shrink-0") { raw safe(icon) }
          div(class: "flex-1 min-w-0") do
            p(class: "font-semibold text-foreground group-hover:text-primary transition-colors") { name }
            p(class: "text-sm text-muted-foreground mt-0.5 truncate") { description }
          end
          div(class: "text-muted-foreground group-hover:text-primary transition-colors flex-shrink-0") do
            raw safe(EXTERNAL_LINK_ICON)
          end
        end
      end
    end
  end

  EXTERNAL_LINK_ICON = <<~SVG.freeze
    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
        d="M10 6H6a2 2 0 00-2 2v10a2 2 0 002 2h10a2 2 0 002-2v-4M14 4h6m0 0v6m0-6L10 14"/>
    </svg>
  SVG
end
