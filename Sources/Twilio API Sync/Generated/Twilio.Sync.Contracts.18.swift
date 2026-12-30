public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service {
    public struct Streams: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Sync.Path.V1.Service {
    public var streams: Twilio.Sync.Path.V1.Service.Streams { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Sync.Path.V1.Service.Streams {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Sync.Failure) -> TwilioSyncContracts.API.V1.Services.Streams.Reply.List {
        try await self.contract.v1.services.streams.list(
            serviceSid: self.serviceSid,
            TwilioSyncContracts.API.V1.Services.Streams.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(uniqueName: String? = nil, ttl: Int64? = nil) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncStream {
        try await self.contract.v1.services.streams.create(serviceSid: self.serviceSid, TwilioSyncContracts.API.V1.Services.Streams.Request.Create(uniqueName: uniqueName, ttl: ttl))
    }
}
