public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.ControlPlane.Store {
    public struct TraitGroups: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
    }
}

extension Twilio.Memory.Path.V1.ControlPlane.Store {
    public var traitGroups: Twilio.Memory.Path.V1.ControlPlane.Store.TraitGroups { .init(contract: contract, storeId: storeId) }
}

extension Twilio.Memory.Path.V1.ControlPlane.Store.TraitGroups {
    public func list(
        includeTraits: Bool? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        orderBy: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.ListQuery.OrderBy? = nil
    ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.List {
        try await self.contract.v1.controlPlane.stores.traitGroups.list(
            storeId: self.storeId,
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.ListQuery(includeTraits: includeTraits, pageSize: pageSize, pageToken: pageToken, orderBy: orderBy)
        )
    }

    public func create(
        displayName: String,
        description: String? = nil,
        traits: [String: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.Create.Traits]? = nil
    ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Create {
        try await self.contract.v1.controlPlane.stores.traitGroups.create(
            storeId: self.storeId,
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.Create(displayName: displayName, description: description, traits: traits)
        ).body
    }

    public func createReply(
        displayName: String,
        description: String? = nil,
        traits: [String: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.Create.Traits]? = nil
    ) async throws(Twilio.Memory.Failure)
        -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.CreateHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Create>
    {
        try await self.contract.v1.controlPlane.stores.traitGroups.create(
            storeId: self.storeId,
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.Create(displayName: displayName, description: description, traits: traits)
        )
    }
}
