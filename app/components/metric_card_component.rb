# frozen_string_literal: true

class MetricCardComponent < ViewComponent::Base
  def initialize(label:, value:, delta:, positive: true)
    @label = label
    @value = value
    @delta = delta
    @positive = positive
  end

  attr_reader :label, :value, :delta, :positive
end
