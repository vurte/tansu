# frozen_string_literal: true

module TansParser
  class Error < StandardError; end
end

require_relative "tans_parser/version"
require_relative "tans_parser/ansi_parser"
require_relative "tans_parser/ansi_utils"
require_relative "tans_parser/element"
require_relative "tans_parser/selector"
require_relative "tans_parser/scoped_selector"
require_relative "tans_parser/state"

module TansParser
  # Convenience: parse raw ANSI output directly into a State.
  #
  #   state = TansParser.parse(raw_output, rows: 24, cols: 80)
  #   state.find_text("error")
  #
  # Equivalent to:
  #   data = TansParser::ANSIParser.parse(raw_output, rows: 24, cols: 80)
  #   state = TansParser::State.new(data)
  def self.parse(raw, rows = 40, cols = 120)
    data = ANSIParser.parse(raw, rows, cols)
    State.new(data)
  end
end
