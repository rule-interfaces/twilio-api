public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.ControlPlane.Store {
    public struct DataMappings: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
    }
}

extension Twilio.Memory.Path.V1.ControlPlane.Store {
    public var dataMappings: Twilio.Memory.Path.V1.ControlPlane.Store.DataMappings { .init(contract: contract, storeId: storeId) }
}

extension Twilio.Memory.Path.V1.ControlPlane.Store.DataMappings {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        orderBy: TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.ListQuery.OrderBy? = nil,
        type: TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.ListQuery.TypeValue? = nil
    ) async throws(Twilio.Memory.Failure) -> Twilio.Memory.DataMappingList {
        try await self.contract.v1.controlPlane.stores.dataMappings.list(
            storeId: self.storeId,
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, orderBy: orderBy, type: type)
        )
    }

    public func create(
        displayName: String,
        mappingTo: Twilio.Memory.DataMappingToTraits,
        mappingFrom: Twilio.Memory.DataMappingFromTypes,
        description: String? = nil,
        isEnabled: Bool? = nil
    ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.Create {
        try await self.contract.v1.controlPlane.stores.dataMappings.create(
            storeId: self.storeId,
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.Create(
                displayName: displayName,
                mappingTo: mappingTo,
                mappingFrom: mappingFrom,
                description: description,
                isEnabled: isEnabled
            )
        ).body
    }

    public func createReply(
        displayName: String,
        mappingTo: Twilio.Memory.DataMappingToTraits,
        mappingFrom: Twilio.Memory.DataMappingFromTypes,
        description: String? = nil,
        isEnabled: Bool? = nil
    ) async throws(Twilio.Memory.Failure)
        -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.CreateHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Reply.Create>
    {
        try await self.contract.v1.controlPlane.stores.dataMappings.create(
            storeId: self.storeId,
            TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Request.Create(
                displayName: displayName,
                mappingTo: mappingTo,
                mappingFrom: mappingFrom,
                description: description,
                isEnabled: isEnabled
            )
        )
    }
}
