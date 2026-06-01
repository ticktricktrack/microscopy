class Views::Videos::FormView < Views::Base
  def initialize(video:)
    @video = video
  end

  def view_template
    form_with(model: @video, url: videos_path, class: "space-y-5") do |_f|
      div(class: "grid grid-cols-1 md:grid-cols-2 gap-4") do
        form_field(:title, "Title", required: true) do
          Input(type: :text, name: "video[title]", id: "video_title",
                value: @video.title.to_s, placeholder: "My microscopy video", required: true)
        end

        form_field(:youtube_link, "YouTube URL", required: true) do
          Input(type: :url, name: "video[youtube_link]", id: "video_youtube_link",
                value: @video.youtube_link.to_s, placeholder: "https://www.youtube.com/watch?v=...")
        end

        form_field(:upload_date, "Upload Date", required: true) do
          Input(type: :date, name: "video[upload_date]", id: "video_upload_date",
                value: @video.upload_date.to_s)
        end

        form_field(:preview_image, "Preview Image URL") do
          Input(type: :url, name: "video[preview_image]", id: "video_preview_image",
                value: @video.preview_image.to_s, placeholder: "https://img.youtube.com/vi/...")
        end

        form_field(:reddit_link, "Reddit Link") do
          Input(type: :url, name: "video[reddit_link]", id: "video_reddit_link",
                value: @video.reddit_link.to_s, placeholder: "https://www.reddit.com/r/microscopy/...")
        end
      end

      form_field(:description, "Description") do
        Textarea(name: "video[description]", id: "video_description", rows: 3,
                 placeholder: "Describe your video...") { plain @video.description.to_s }
      end

      div(class: "flex gap-2 pt-2") do
        Button(type: :submit, variant: :primary) { "Save Video" }
        Button(type: :button, variant: :outline,
               data: { action: "click->ruby-ui--collapsible#close" }) { "Cancel" }
      end
    end
  end

  private

  def form_field(attr, label_text, required: false)
    FormField() do
      FormFieldLabel(for: "video_#{attr}") do
        plain label_text
        span(class: "text-destructive ml-0.5") { "*" } if required
      end
      yield
      FormFieldError() { @video.errors[attr].first.to_s }
    end
  end
end
