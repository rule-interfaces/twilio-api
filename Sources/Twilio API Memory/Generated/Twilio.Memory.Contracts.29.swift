public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.ControlPlane.Store {
    public struct TraitGroup: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
        package let traitGroupName: String
    }
}

extension Twilio.Memory.Path.V1.ControlPlane.Store {
    public func traitGroup(_ traitGroupName: String) -> Twilio.Memory.Path.V1.ControlPlane.Store.TraitGroup { .init(contract: contract, storeId: storeId, traitGroupName: traitGroupName) }
}

extension Twilio.Memory.Path.V1.ControlPlane.Store.TraitGroup {
    public func get(
        includeTraits: Bool? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        orderBy: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.GetQuery.OrderBy? = nil
    ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Get {
        try await self.contract.v1.controlPlane.stores.traitGroups.get(
            storeId: self.storeId,
            traitGroupName: self.traitGroupName,
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.GetQuery(includeTraits: includeTraits, pageSize: pageSize, pageToken: pageToken, orderBy: orderBy)
        ).body
    }

    public func update(
        description: String? = nil,
        traits: [String: Twilio.Memory.TraitDefinition]? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Update {
        try await self.contract.v1.controlPlane.stores.traitGroups.update(
            storeId: self.storeId,
            traitGroupName: self.traitGroupName,
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.Update(description: description, traits: traits)
        ).body
    }

    public func delete() async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Delete {
        try await self.contract.v1.controlPlane.stores.traitGroups.delete(storeId: self.storeId, traitGroupName: self.traitGroupName).body
    }

    public func getReply(
        includeTraits: Bool? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        orderBy: TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.GetQuery.OrderBy? = nil
    ) async throws(Twilio.Memory.Failure)
        -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.GetHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Get>
    {
        try await self.contract.v1.controlPlane.stores.traitGroups.get(
            storeId: self.storeId,
            traitGroupName: self.traitGroupName,
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.GetQuery(includeTraits: includeTraits, pageSize: pageSize, pageToken: pageToken, orderBy: orderBy)
        )
    }

    public func updateReply(
        description: String? = nil,
        traits: [String: Twilio.Memory.TraitDefinition]? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Memory.Failure)
        -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.UpdateHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Update>
    {
        try await self.contract.v1.controlPlane.stores.traitGroups.update(
            storeId: self.storeId,
            traitGroupName: self.traitGroupName,
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Request.Update(description: description, traits: traits)
        )
    }

    public func deleteReply() async throws(Twilio.Memory.Failure)
        -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.DeleteHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Reply.Delete>
    {
        try await self.contract.v1.controlPlane.stores.traitGroups.delete(storeId: self.storeId, traitGroupName: self.traitGroupName)
    }
}
