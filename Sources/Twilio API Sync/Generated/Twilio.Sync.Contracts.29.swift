public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service.List {
    public struct Permission: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
        package let listSid: String
        package let identity: String
    }
}

extension Twilio.Sync.Path.V1.Service.List {
    public func permission(_ identity: String) -> Twilio.Sync.Path.V1.Service.List.Permission { .init(contract: contract, serviceSid: serviceSid, listSid: listSid, identity: identity) }
}

extension Twilio.Sync.Path.V1.Service.List.Permission {
    public func get() async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncListPermission {
        try await self.contract.v1.services.lists.permissions.get(serviceSid: self.serviceSid, listSid: self.listSid, identity: self.identity)
    }

    public func update(read: Bool, write: Bool, manage: Bool) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncListPermission {
        try await self.contract.v1.services.lists.permissions.update(
            serviceSid: self.serviceSid,
            listSid: self.listSid,
            identity: self.identity,
            TwilioSyncContracts.API.V1.Services.Lists.Permissions.Request.Update(read: read, write: write, manage: manage)
        )
    }

    public func delete() async throws(Twilio.Sync.Failure) {
        try await self.contract.v1.services.lists.permissions.delete(serviceSid: self.serviceSid, listSid: self.listSid, identity: self.identity)
    }
}
