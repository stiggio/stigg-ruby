# frozen_string_literal: true

module Stigg
  module Models
    module V1Beta
      module Customers
        # @see Stigg::Resources::V1Beta::Customers::Assignments#list
        class AssignmentListParams < Stigg::Internal::Type::BaseModel
          extend Stigg::Internal::Type::RequestParameters::Converter
          include Stigg::Internal::Type::RequestParameters

          # @!attribute id
          #
          #   @return [String]
          required :id, String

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
          #   Filter assignments to a specific currency, by its ID. Mutually exclusive with
          #   `featureId`.
          #
          #   @return [String, nil]
          optional :currency_id, String

          # @!attribute entity_id
          #   Filter assignments to a specific entity ID
          #
          #   @return [String, nil]
          optional :entity_id, String

          # @!attribute feature_id
          #   Filter assignments to a specific feature, by its ID. Mutually exclusive with
          #   `currencyId`.
          #
          #   @return [String, nil]
          optional :feature_id, String

          # @!attribute limit
          #   Maximum number of items to return
          #
          #   @return [Integer, nil]
          optional :limit, Integer

          # @!attribute resource_id
          #   The customer's resource (subscription) whose own governance tree to use. Omit to
          #   use the customer's tree.
          #
          #   @return [String, nil]
          optional :resource_id, String

          # @!attribute x_account_id
          #
          #   @return [String, nil]
          optional :x_account_id, String

          # @!attribute x_environment_id
          #
          #   @return [String, nil]
          optional :x_environment_id, String

          # @!method initialize(id:, after: nil, before: nil, currency_id: nil, entity_id: nil, feature_id: nil, limit: nil, resource_id: nil, x_account_id: nil, x_environment_id: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Stigg::Models::V1Beta::Customers::AssignmentListParams} for more details.
          #
          #   @param id [String]
          #
          #   @param after [String] Return items that come after this cursor
          #
          #   @param before [String] Return items that come before this cursor
          #
          #   @param currency_id [String] Filter assignments to a specific currency, by its ID. Mutually exclusive with `f
          #
          #   @param entity_id [String] Filter assignments to a specific entity ID
          #
          #   @param feature_id [String] Filter assignments to a specific feature, by its ID. Mutually exclusive with `cu
          #
          #   @param limit [Integer] Maximum number of items to return
          #
          #   @param resource_id [String] The customer's resource (subscription) whose own governance tree to use. Omit to
          #
          #   @param x_account_id [String]
          #
          #   @param x_environment_id [String]
          #
          #   @param request_options [Stigg::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
