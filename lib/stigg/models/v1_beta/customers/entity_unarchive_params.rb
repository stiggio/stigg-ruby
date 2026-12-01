# frozen_string_literal: true

module Stigg
  module Models
    module V1Beta
      module Customers
        # @see Stigg::Resources::V1Beta::Customers::Entities#unarchive
        class EntityUnarchiveParams < Stigg::Internal::Type::BaseModel
          extend Stigg::Internal::Type::RequestParameters::Converter
          include Stigg::Internal::Type::RequestParameters

          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute ids
          #   Entity identifiers to act on
          #
          #   @return [Array<String>]
          required :ids, Stigg::Internal::Type::ArrayOf[String]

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

          # @!method initialize(id:, ids:, resource_id: nil, x_account_id: nil, x_environment_id: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Stigg::Models::V1Beta::Customers::EntityUnarchiveParams} for more details.
          #
          #   @param id [String]
          #
          #   @param ids [Array<String>] Entity identifiers to act on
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
