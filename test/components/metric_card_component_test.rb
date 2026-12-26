# frozen_string_literal: true

require "test_helper"

class MetricCardComponentTest < ViewComponent::TestCase
  test "renders positive metric card" do
    rendered = render_inline(
      MetricCardComponent.new(
        label: "Snapshots Captured",
        value: "4,892",
        delta: "+8.7%",
        positive: true
      )
    )

    assert_includes rendered.to_html, "4,892"
    snap(rendered, "MetricCardComponent - positive", dimensions: [{ width: 420, height: 180 }], layout: true)
  end
end
