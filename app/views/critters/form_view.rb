class Views::Critters::FormView < Views::Base
  def initialize(critter:)
    @critter = critter
  end

  def view_template
    form_with(model: @critter, url: critters_path, class: "space-y-5") do |_f|
      div(class: "grid grid-cols-1 md:grid-cols-2 gap-4") do
        critter_field(:name, "Name", required: true) do
          Input(type: :text, name: "critter[name]", id: "critter_name",
                value: @critter.name.to_s, placeholder: "e.g. Water Bear", required: true)
        end

        critter_field(:latin_name, "Latin Name") do
          Input(type: :text, name: "critter[latin_name]", id: "critter_latin_name",
                value: @critter.latin_name.to_s, placeholder: "e.g. Ramazzottius oberhaeuseri")
        end
      end

      critter_field(:description, "Description") do
        Textarea(name: "critter[description]", id: "critter_description", rows: 3,
                 placeholder: "Describe this critter...") { plain @critter.description.to_s }
      end

      div(class: "flex gap-2 pt-2") do
        Button(type: :submit, variant: :primary) { "Save Critter" }
        Button(type: :button, variant: :outline,
               data: { action: "click->ruby-ui--collapsible#close" }) { "Cancel" }
      end
    end
  end

  private

  def critter_field(attr, label_text, required: false)
    FormField() do
      FormFieldLabel(for: "critter_#{attr}") do
        plain label_text
        span(class: "text-destructive ml-0.5") { "*" } if required
      end
      yield
      FormFieldError() { @critter.errors[attr].first.to_s }
    end
  end
end
