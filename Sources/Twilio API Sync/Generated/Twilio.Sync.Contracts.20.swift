public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service {
    public struct Maps: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Sync.Path.V1.Service {
    public var maps: Twilio.Sync.Path.V1.Service.Maps { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Sync.Path.V1.Service.Maps {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Sync.Failure) -> TwilioSyncContracts.API.V1.Services.Maps.Reply.List {
        try await self.contract.v1.services.maps.list(serviceSid: self.serviceSid, TwilioSyncContracts.API.V1.Services.Maps.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(uniqueName: String? = nil, ttl: Int64? = nil, collectionTtl: Int64? = nil) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncMap {
        try await self.contract.v1.services.maps.create(
            serviceSid: self.serviceSid,
            TwilioSyncContracts.API.V1.Services.Maps.Request.Create(uniqueName: uniqueName, ttl: ttl, collectionTtl: collectionTtl)
        )
    }
}
