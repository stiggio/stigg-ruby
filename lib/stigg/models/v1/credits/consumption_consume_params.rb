# frozen_string_literal: true

module Stigg
  module Models
    module V1
      module Credits
        # @see Stigg::Resources::V1::Credits::Consumption#consume
        class ConsumptionConsumeParams < Stigg::Internal::Type::BaseModel
          extend Stigg::Internal::Type::RequestParameters::Converter
          include Stigg::Internal::Type::RequestParameters

          # @!attribute amount
          #   The amount of credits to consume
          #
          #   @return [Float]
          required :amount, Float

          # @!attribute currency_id
          #   The credit currency to consume from (required)
          #
          #   @return [String]
          required :currency_id, String, api_name: :currencyId

          # @!attribute customer_id
          #   The customer to consume credits from (required)
          #
          #   @return [String]
          required :customer_id, String, api_name: :customerId

          # @!attribute created_at
          #   Optional timestamp the consumption is attributed to
          #
          #   @return [Time, nil]
          optional :created_at, Time, api_name: :createdAt

          # @!attribute dimensions
          #   Optional dimensions describing the consumption
          #
          #   @return [Hash{Symbol=>String, Float, Boolean}, nil]
          optional :dimensions,
                   -> { Stigg::Internal::Type::HashOf[union: Stigg::V1::Credits::ConsumptionConsumeParams::Dimension] }

          # @!attribute body_idempotency_key
          #   @deprecated
          #
          #   Deprecated: send the Idempotency-Key header instead. A unique key used to
          #   deduplicate the consumption. A request must send this key or the header.
          #
          #   @return [String, nil]
          optional :body_idempotency_key, String, api_name: :idempotencyKey

          # @!attribute resource_id
          #   Optional resource the consumption is attributed to
          #
          #   @return [String, nil]
          optional :resource_id, String, api_name: :resourceId

          # @!attribute header_idempotency_key
          #
          #   @return [String, nil]
          optional :header_idempotency_key, String

          # @!attribute x_account_id
          #
          #   @return [String, nil]
          optional :x_account_id, String

          # @!attribute x_environment_id
          #
          #   @return [String, nil]
          optional :x_environment_id, String

          # @!method initialize(amount:, currency_id:, customer_id:, created_at: nil, dimensions: nil, body_idempotency_key: nil, resource_id: nil, header_idempotency_key: nil, x_account_id: nil, x_environment_id: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Stigg::Models::V1::Credits::ConsumptionConsumeParams} for more details.
          #
          #   @param amount [Float] The amount of credits to consume
          #
          #   @param currency_id [String] The credit currency to consume from (required)
          #
          #   @param customer_id [String] The customer to consume credits from (required)
          #
          #   @param created_at [Time] Optional timestamp the consumption is attributed to
          #
          #   @param dimensions [Hash{Symbol=>String, Float, Boolean}] Optional dimensions describing the consumption
          #
          #   @param body_idempotency_key [String] Deprecated: send the Idempotency-Key header instead. A unique key used to dedupl
          #
          #   @param resource_id [String] Optional resource the consumption is attributed to
          #
          #   @param header_idempotency_key [String]
          #
          #   @param x_account_id [String]
          #
          #   @param x_environment_id [String]
          #
          #   @param request_options [Stigg::RequestOptions, Hash{Symbol=>Object}]

          module Dimension
            extend Stigg::Internal::Type::Union

            variant String

            variant Float

            variant Stigg::Internal::Type::Boolean

            # @!method self.variants
            #   @return [Array(String, Float, Boolean)]
          end
        end
      end
    end
  end
end
