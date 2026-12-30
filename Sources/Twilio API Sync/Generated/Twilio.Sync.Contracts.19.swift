public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service {
    public struct Lists: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Sync.Path.V1.Service {
    public var lists: Twilio.Sync.Path.V1.Service.Lists { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Sync.Path.V1.Service.Lists {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Sync.Failure) -> TwilioSyncContracts.API.V1.Services.Lists.Reply.List {
        try await self.contract.v1.services.lists.list(serviceSid: self.serviceSid, TwilioSyncContracts.API.V1.Services.Lists.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(uniqueName: String? = nil, ttl: Int64? = nil, collectionTtl: Int64? = nil) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncList {
        try await self.contract.v1.services.lists.create(
            serviceSid: self.serviceSid,
            TwilioSyncContracts.API.V1.Services.Lists.Request.Create(uniqueName: uniqueName, ttl: ttl, collectionTtl: collectionTtl)
        )
    }
}
