public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service {
    public struct Map: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
        package let mapSid: String
    }
}

extension Twilio.Sync.Path.V1.Service {
    public func map(_ mapSid: String) -> Twilio.Sync.Path.V1.Service.Map { .init(contract: contract, serviceSid: serviceSid, mapSid: mapSid) }
}

extension Twilio.Sync.Path.V1.Service.Map {
    public func get() async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncMap { try await self.contract.v1.services.maps.get(serviceSid: self.serviceSid, mapSid: self.mapSid) }

    public func update(ttl: Int64? = nil, collectionTtl: Int64? = nil) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncMap {
        try await self.contract.v1.services.maps.update(
            serviceSid: self.serviceSid,
            mapSid: self.mapSid,
            TwilioSyncContracts.API.V1.Services.Maps.Request.Update(ttl: ttl, collectionTtl: collectionTtl)
        )
    }

    public func delete() async throws(Twilio.Sync.Failure) { try await self.contract.v1.services.maps.delete(serviceSid: self.serviceSid, mapSid: self.mapSid) }
}
