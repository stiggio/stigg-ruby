# frozen_string_literal: true

module Stigg
  module Models
    module V1
      # @see Stigg::Resources::V1::Credits#get_usage
      class CreditGetUsageParams < Stigg::Internal::Type::BaseModel
        extend Stigg::Internal::Type::RequestParameters::Converter
        include Stigg::Internal::Type::RequestParameters

        # @!attribute customer_id
        #   Filter by customer ID (required)
        #
        #   @return [String]
        required :customer_id, String

        # @!attribute after
        #   Return items that come after this cursor
        #
        #   @return [String, nil]
        optional :after, String

        # @!attribute before
        #   Return items that come before this cursor
        #
        #   @return [String, nil]
        optional :before, String

        # @!attribute currency_id
        #   Filter by currency ID. Optional. When omitted, defaults to the oldest active
        #   currency in the environment by creation date. Archived currencies are excluded
        #   from the default. If the default currency has no usage for this customer,
        #   `series` is empty. The response's `currency` field shows which currency was used
        #
        #   @return [String, nil]
        optional :currency_id, String

        # @!attribute end_date
        #   End date for the credit usage time range (ISO 8601). Defaults to now when
        #   startDate is provided
        #
        #   @return [Time, nil]
        optional :end_date, Time

        # @!attribute group_by
        #   Comma-separated list of keys to group usage series by: up to 3 custom dimension
        #   keys, optionally combined with the reserved key `featureId` to also split each
        #   series by feature (e.g. `featureId,userId`). Each key matches
        #   /^[a-zA-Z0-9_$-]+$/
        #
        #   @return [String, nil]
        optional :group_by, String

        # @!attribute limit
        #   Maximum number of items to return
        #
        #   @return [Integer, nil]
        optional :limit, Integer

        # @!attribute resource_id
        #   Filter by resource ID
        #
        #   @return [String, nil]
        optional :resource_id, String

        # @!attribute start_date
        #   Start date for the credit usage time range (ISO 8601). Takes precedence over
        #   timeRange when provided
        #
        #   @return [Time, nil]
        optional :start_date, Time

        # @!attribute time_range
        #   Time range for usage data (LAST_DAY, LAST_WEEK, LAST_MONTH, LAST_YEAR). Defaults
        #   to LAST_MONTH
        #
        #   @return [Symbol, Stigg::Models::V1::CreditGetUsageParams::TimeRange, nil]
        optional :time_range, enum: -> { Stigg::V1::CreditGetUsageParams::TimeRange }

        # @!attribute x_account_id
        #
        #   @return [String, nil]
        optional :x_account_id, String

        # @!attribute x_environment_id
        #
        #   @return [String, nil]
        optional :x_environment_id, String

        # @!method initialize(customer_id:, after: nil, before: nil, currency_id: nil, end_date: nil, group_by: nil, limit: nil, resource_id: nil, start_date: nil, time_range: nil, x_account_id: nil, x_environment_id: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Stigg::Models::V1::CreditGetUsageParams} for more details.
        #
        #   @param customer_id [String] Filter by customer ID (required)
        #
        #   @param after [String] Return items that come after this cursor
        #
        #   @param before [String] Return items that come before this cursor
        #
        #   @param currency_id [String] Filter by currency ID. Optional. When omitted, defaults to the oldest active cur
        #
        #   @param end_date [Time] End date for the credit usage time range (ISO 8601). Defaults to now when startD
        #
        #   @param group_by [String] Comma-separated list of keys to group usage series by: up to 3 custom dimension
        #
        #   @param limit [Integer] Maximum number of items to return
        #
        #   @param resource_id [String] Filter by resource ID
        #
        #   @param start_date [Time] Start date for the credit usage time range (ISO 8601). Takes precedence over tim
        #
        #   @param time_range [Symbol, Stigg::Models::V1::CreditGetUsageParams::TimeRange] Time range for usage data (LAST_DAY, LAST_WEEK, LAST_MONTH, LAST_YEAR). Defaults
        #
        #   @param x_account_id [String]
        #
        #   @param x_environment_id [String]
        #
        #   @param request_options [Stigg::RequestOptions, Hash{Symbol=>Object}]

        # Time range for usage data (LAST_DAY, LAST_WEEK, LAST_MONTH, LAST_YEAR). Defaults
        # to LAST_MONTH
        module TimeRange
          extend Stigg::Internal::Type::Enum

          LAST_DAY = :LAST_DAY
          LAST_WEEK = :LAST_WEEK
          LAST_MONTH = :LAST_MONTH
          LAST_YEAR = :LAST_YEAR

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
