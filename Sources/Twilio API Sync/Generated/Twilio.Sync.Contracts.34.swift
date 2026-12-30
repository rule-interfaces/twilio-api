public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service.Map {
    public struct Permission: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
        package let mapSid: String
        package let identity: String
    }
}

extension Twilio.Sync.Path.V1.Service.Map {
    public func permission(_ identity: String) -> Twilio.Sync.Path.V1.Service.Map.Permission { .init(contract: contract, serviceSid: serviceSid, mapSid: mapSid, identity: identity) }
}

extension Twilio.Sync.Path.V1.Service.Map.Permission {
    public func get() async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncMapPermission {
        try await self.contract.v1.services.maps.permissions.get(serviceSid: self.serviceSid, mapSid: self.mapSid, identity: self.identity)
    }

    public func update(read: Bool, write: Bool, manage: Bool) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncMapPermission {
        try await self.contract.v1.services.maps.permissions.update(
            serviceSid: self.serviceSid,
            mapSid: self.mapSid,
            identity: self.identity,
            TwilioSyncContracts.API.V1.Services.Maps.Permissions.Request.Update(read: read, write: write, manage: manage)
        )
    }

    public func delete() async throws(Twilio.Sync.Failure) { try await self.contract.v1.services.maps.permissions.delete(serviceSid: self.serviceSid, mapSid: self.mapSid, identity: self.identity) }
}
