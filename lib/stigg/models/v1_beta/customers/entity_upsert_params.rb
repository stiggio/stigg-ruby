# frozen_string_literal: true

module Stigg
  module Models
    module V1Beta
      module Customers
        # @see Stigg::Resources::V1Beta::Customers::Entities#upsert
        class EntityUpsertParams < Stigg::Internal::Type::BaseModel
          extend Stigg::Internal::Type::RequestParameters::Converter
          include Stigg::Internal::Type::RequestParameters

          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute entities
          #   List of entities to create or update (1-100 entries)
          #
          #   @return [Array<Stigg::Models::V1Beta::Customers::EntityUpsertParams::Entity>]
          required :entities,
                   -> { Stigg::Internal::Type::ArrayOf[Stigg::V1Beta::Customers::EntityUpsertParams::Entity] }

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

          # @!method initialize(id:, entities:, resource_id: nil, x_account_id: nil, x_environment_id: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Stigg::Models::V1Beta::Customers::EntityUpsertParams} for more details.
          #
          #   @param id [String]
          #
          #   @param entities [Array<Stigg::Models::V1Beta::Customers::EntityUpsertParams::Entity>] List of entities to create or update (1-100 entries)
          #
          #   @param resource_id [String] The customer's resource (subscription) whose own governance tree to use. Omit to
          #
          #   @param x_account_id [String]
          #
          #   @param x_environment_id [String]
          #
          #   @param request_options [Stigg::RequestOptions, Hash{Symbol=>Object}]

          class Entity < Stigg::Internal::Type::BaseModel
            # @!attribute id
            #   The unique identifier for the entity
            #
            #   @return [String]
            required :id, String

            # @!attribute display_name
            #   Human-readable name for the entity. Omit to preserve the stored value, or send
            #   an empty string or null to clear it.
            #
            #   @return [String, nil]
            optional :display_name, String, api_name: :displayName, nil?: true

            # @!attribute entity_type_id
            #   The entity type ID this entity instantiates. Required when creating a new
            #   entity; on a re-upsert may be omitted to preserve the existing type. Governance
            #   returns 400 if missing on create.
            #
            #   @return [String, nil]
            optional :entity_type_id, String, api_name: :entityTypeId

            # @!attribute metadata
            #   Free-form key/value metadata. Patch semantics: empty-string value removes a key,
            #   omitted keys are preserved.
            #
            #   @return [Hash{Symbol=>String}, nil]
            optional :metadata, Stigg::Internal::Type::HashOf[String]

            # @!method initialize(id:, display_name: nil, entity_type_id: nil, metadata: nil)
            #   Some parameter documentations has been truncated, see
            #   {Stigg::Models::V1Beta::Customers::EntityUpsertParams::Entity} for more details.
            #
            #   A single entity to create or update.
            #
            #   @param id [String] The unique identifier for the entity
            #
            #   @param display_name [String, nil] Human-readable name for the entity. Omit to preserve the stored value, or send a
            #
            #   @param entity_type_id [String] The entity type ID this entity instantiates. Required when creating a new entity
            #
            #   @param metadata [Hash{Symbol=>String}] Free-form key/value metadata. Patch semantics: empty-string value removes a key,
          end
        end
      end
    end
  end
end
