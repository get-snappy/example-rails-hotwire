# frozen_string_literal: true

class AlertComponent < ViewComponent::Base
  KINDS = %i[info success warning].freeze

  def initialize(kind:, title:, message:)
    @kind = KINDS.include?(kind.to_sym) ? kind.to_sym : :info
    @title = title
    @message = message
  end

  attr_reader :kind, :title, :message
end
