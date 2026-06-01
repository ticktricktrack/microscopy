class Views::Pages::MicroscopeView < Views::Base
  IMAGES = [
    { src: "", alt: "Microscope overview" },
    { src: "", alt: "Objective lenses" },
    { src: "", alt: "Stage and controls" },
    { src: "", alt: "Eyepiece and focus knobs" },
  ].freeze

  def view_template
    content_for(:title, "My Microscope – Microscopy")

    div(class: "w-full max-w-4xl mx-auto") do
      div(class: "mb-8") do
        Heading(level: 1) { "My Microscope" }
        Text(as: "p", size: "2", weight: "muted", class: "mt-1") { "The setup behind the videos" }
      end

      Separator(class: "mb-8")

      Card(class: "p-6 mb-8") do
        Text(as: "p", size: "3") do
          plain "I use a "
          span(class: "font-semibold") { "compound brightfield microscope" }
          plain " for most of my videos, capable of magnifications from 40× up to 1000× with oil immersion. " \
                "The microscope is equipped with plan-achromatic objectives and a trinocular head for camera attachment. " \
                "Most footage is captured using a CMOS camera mounted on the third eyepiece port, connected directly to a computer for live capture and recording."
        end
      end

      div(class: "grid grid-cols-1 sm:grid-cols-2 gap-4") do
        IMAGES.each { |image| microscope_image(image) }
      end
    end
  end

  private

  def microscope_image(image)
    Card(class: "overflow-hidden") do
      if image[:src].present?
        img(src: image[:src], alt: image[:alt], class: "w-full h-56 object-cover")
      else
        div(class: "w-full h-56 bg-muted flex flex-col items-center justify-center gap-2") do
          raw safe(PLACEHOLDER_ICON)
          Text(size: "2", weight: "muted") { image[:alt] }
        end
      end
    end
  end

  PLACEHOLDER_ICON = <<~SVG.freeze
    <svg class="w-10 h-10 text-muted-foreground/40" fill="none" stroke="currentColor" viewBox="0 0 24 24">
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
        d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 16M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z"/>
    </svg>
  SVG
end
