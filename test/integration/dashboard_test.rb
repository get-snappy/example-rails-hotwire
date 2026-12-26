# frozen_string_literal: true

require "test_helper"

class DashboardTest < ActionDispatch::IntegrationTest
  test "renders dashboard across desktop and mobile viewports" do
    get root_path
    assert_response :success

    snap(
      response.body,
      "Dashboard - Responsive",
      dimensions: [
        { width: 1280, height: 720 },
        { width: 375, height: 812 }
      ],
      playwright_options: { full_page: true }
    )
  end

  test "renders dashboard in dark mode" do
    get root_path
    assert_response :success

    snap(
      response.body,
      "Dashboard - Dark Mode",
      dimensions: [{ width: 1280, height: 720 }],
      playwright_options: { full_page: true, dark_mode: true }
    )
  end
end
