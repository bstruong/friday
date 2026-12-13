# frozen_string_literal: true

module FRIDAY
  module Vault
    # Deterministic ledger break finder (Sapphire analog / eval reference).
    module ReconAdapter
      Result = Data.define(:broken_index, :expected_amount_cents, :source)

      module_function

      def find_break(opening_cents:, closing_cents:, entry_cents:, broken_index:)
        entries = Array(entry_cents).map(&:to_i)
        idx = broken_index.to_i
        raise ArgumentError, "broken_index out of range" if idx.negative? || idx >= entries.size

        others = entries.each_with_index.sum { |amt, i| i == idx ? 0 : amt }
        expected = closing_cents.to_i - opening_cents.to_i - others
        Result.new(broken_index: idx, expected_amount_cents: expected, source: "adapter")
      end

      def to_json_object(result)
        {
          "broken_index" => result.broken_index,
          "expected_amount_cents" => result.expected_amount_cents,
          "source" => result.source
        }
      end
    end
  end
end
