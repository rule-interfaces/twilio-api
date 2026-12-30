public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service.Map {
    public struct Permissions: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
        package let mapSid: String
    }
}

extension Twilio.Sync.Path.V1.Service.Map {
    public var permissions: Twilio.Sync.Path.V1.Service.Map.Permissions { .init(contract: contract, serviceSid: serviceSid, mapSid: mapSid) }
}

extension Twilio.Sync.Path.V1.Service.Map.Permissions {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Sync.Failure) -> TwilioSyncContracts.API.V1.Services.Maps.Permissions.Reply.List {
        try await self.contract.v1.services.maps.permissions.list(
            serviceSid: self.serviceSid,
            mapSid: self.mapSid,
            TwilioSyncContracts.API.V1.Services.Maps.Permissions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
