# frozen_string_literal: true

class DashboardController < ApplicationController
  def index
    @metrics = [
      { label: "Active Builds", value: "128", delta: "+14.2%", positive: true },
      { label: "Snapshots Captured", value: "4,892", delta: "+8.7%", positive: true },
      { label: "Flaky Rate", value: "0.0%", delta: "-1.2%", positive: true }
    ]

    @builds = [
      { id: "build-512", branch: "feat/hotwire-streams", snapshots: 18, status: "Approved" },
      { id: "build-511", branch: "fix/alert-contrast", snapshots: 12, status: "Changes Requested" },
      { id: "build-510", branch: "main", snapshots: 36, status: "Baseline" }
    ]
  end
end
