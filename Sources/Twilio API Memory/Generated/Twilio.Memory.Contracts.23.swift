public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.ControlPlane {
    public struct Stores: Sendable {
        package let contract: TwilioMemoryContracts.API
    }
}

extension Twilio.Memory.Path.V1.ControlPlane {
    public var stores: Twilio.Memory.Path.V1.ControlPlane.Stores { .init(contract: contract) }
}

extension Twilio.Memory.Path.V1.ControlPlane.Stores {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        orderBy: TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.ListQuery.OrderBy? = nil
    ) async throws(Twilio.Memory.Failure) -> Twilio.Memory.ServiceList {
        try await self.contract.v1.controlPlane.stores.list(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, orderBy: orderBy))
    }

    public func create(displayName: String, description: String? = nil) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.Create {
        try await self.contract.v1.controlPlane.stores.create(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.Create(displayName: displayName, description: description)).body
    }

    public func createReply(
        displayName: String,
        description: String? = nil
    ) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.CreateHeaders, TwilioMemoryContracts.API.V1.ControlPlane.Stores.Reply.Create> {
        try await self.contract.v1.controlPlane.stores.create(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Request.Create(displayName: displayName, description: description))
    }
}
