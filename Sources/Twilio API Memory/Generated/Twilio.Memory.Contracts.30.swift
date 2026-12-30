public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.ControlPlane.Store {
    public struct DataMapping: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
        package let dataMappingId: String
    }
}

extension Twilio.Memory.Path.V1.ControlPlane.Store {
    public func dataMapping(_ dataMappingId: String) -> Twilio.Memory.Path.V1.ControlPlane.Store.DataMapping { .init(contract: contract, storeId: storeId, dataMappingId: dataMappingId) }
}

extension Twilio.Memory.Path.V1.ControlPlane.Store.DataMapping {
    public func get() async throws(Twilio.Memory.Failure) -> Twilio.Memory.DataMapping {
        try await self.contract.v1.controlPlane.stores.dataMappings.get(storeId: self.storeId, dataMappingId: self.dataMappingId).body
    }

    public func update(
        displayName: String? = nil,
        description: String? = nil,
        isEnabled: Bool? = nil,
        mappingTo: Twilio.Memory.DataMappingToTraits? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.Update {
        try await self.contract.v1.controlPlane.stores.dataMappings.update(
            storeId: self.storeId,
            dataMappingId: self.dataMappingId,
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.Update(displayName: displayName, description: description, isEnabled: isEnabled, mappingTo: mappingTo)
        ).body
    }

    public func delete() async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.Delete {
        try await self.contract.v1.controlPlane.stores.dataMappings.delete(storeId: self.storeId, dataMappingId: self.dataMappingId).body
    }

    public func getReply() async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.GetHeaders, Twilio.Memory.DataMapping> {
        try await self.contract.v1.controlPlane.stores.dataMappings.get(storeId: self.storeId, dataMappingId: self.dataMappingId)
    }

    public func updateReply(
        displayName: String? = nil,
        description: String? = nil,
        isEnabled: Bool? = nil,
        mappingTo: Twilio.Memory.DataMappingToTraits? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Memory.Failure)
        -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.UpdateHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.Update>
    {
        try await self.contract.v1.controlPlane.stores.dataMappings.update(
            storeId: self.storeId,
            dataMappingId: self.dataMappingId,
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.Update(displayName: displayName, description: description, isEnabled: isEnabled, mappingTo: mappingTo)
        )
    }

    public func deleteReply() async throws(Twilio.Memory.Failure)
        -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.DeleteHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.Delete>
    {
        try await self.contract.v1.controlPlane.stores.dataMappings.delete(storeId: self.storeId, dataMappingId: self.dataMappingId)
    }
}
