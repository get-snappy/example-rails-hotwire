# frozen_string_literal: true

require "test_helper"

class AlertComponentTest < ViewComponent::TestCase
  test "renders info alert" do
    rendered = render_inline(
      AlertComponent.new(
        kind: :info,
        title: "Baseline updated",
        message: "Snapshots on main are now the active visual baseline."
      )
    )

    assert_includes rendered.to_html, "Baseline updated"
    snap(rendered, "AlertComponent - info", dimensions: [{ width: 640, height: 180 }], layout: true)
  end

  test "renders warning alert" do
    rendered = render_inline(
      AlertComponent.new(
        kind: :warning,
        title: "Visual diff detected",
        message: "Review 2 changed snapshots before merging."
      )
    )

    assert_includes rendered.to_html, "Visual diff detected"
    snap(rendered, "AlertComponent - warning", dimensions: [{ width: 640, height: 180 }], layout: true)
  end
end
