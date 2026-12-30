public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.ControlPlane {
    public struct Store: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
    }
}

extension Twilio.Memory.Path.V1.ControlPlane {
    public func store(_ storeId: String) -> Twilio.Memory.Path.V1.ControlPlane.Store { .init(contract: contract, storeId: storeId) }
}

extension Twilio.Memory.Path.V1.ControlPlane.Store {
    public func get() async throws(Twilio.Memory.Failure) -> Twilio.Memory.Store { try await self.contract.v1.controlPlane.stores.get(storeId: self.storeId).body }

    public func update(
        displayName: String? = nil,
        description: String? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.Update {
        try await self.contract.v1.controlPlane.stores.update(
            storeId: self.storeId,
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.Update(displayName: displayName, description: description)
        ).body
    }

    public func delete() async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.Delete {
        try await self.contract.v1.controlPlane.stores.delete(storeId: self.storeId).body
    }

    public func getReply() async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.GetHeaders, Twilio.Memory.Store> {
        try await self.contract.v1.controlPlane.stores.get(storeId: self.storeId)
    }

    public func updateReply(
        displayName: String? = nil,
        description: String? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.UpdateHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.Update> {
        try await self.contract.v1.controlPlane.stores.update(
            storeId: self.storeId,
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.Update(displayName: displayName, description: description)
        )
    }

    public func deleteReply() async throws(Twilio.Memory.Failure)
        -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.DeleteHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.Delete>
    {
        try await self.contract.v1.controlPlane.stores.delete(storeId: self.storeId)
    }
}
