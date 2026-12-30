public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service.List {
    public struct Items: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
        package let listSid: String
    }
}

extension Twilio.Sync.Path.V1.Service.List {
    public var items: Twilio.Sync.Path.V1.Service.List.Items { .init(contract: contract, serviceSid: serviceSid, listSid: listSid) }
}

extension Twilio.Sync.Path.V1.Service.List.Items {
    public func list(
        order: TwilioSyncContracts.API.V1.Services.Lists.Items.Request.ListQuery.Order? = nil,
        from: String? = nil,
        bounds: TwilioSyncContracts.API.V1.Services.Lists.Items.Request.ListQuery.Bounds? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Sync.Failure) -> TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.List {
        try await self.contract.v1.services.lists.items.list(
            serviceSid: self.serviceSid,
            listSid: self.listSid,
            TwilioSyncContracts.API.V1.Services.Lists.Items.Request.ListQuery(order: order, from: from, bounds: bounds, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(data: [String: String], ttl: Int64? = nil, itemTtl: Int64? = nil, collectionTtl: Int64? = nil) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncListItem {
        try await self.contract.v1.services.lists.items.create(
            serviceSid: self.serviceSid,
            listSid: self.listSid,
            TwilioSyncContracts.API.V1.Services.Lists.Items.Request.Create(data: data, ttl: ttl, itemTtl: itemTtl, collectionTtl: collectionTtl)
        ).body
    }

    public func createReply(
        data: [String: String],
        ttl: Int64? = nil,
        itemTtl: Int64? = nil,
        collectionTtl: Int64? = nil
    ) async throws(Twilio.Sync.Failure) -> HTTP.Reply.Message<TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.CreateHeaders, Twilio.Sync.ServiceSyncListItem> {
        try await self.contract.v1.services.lists.items.create(
            serviceSid: self.serviceSid,
            listSid: self.listSid,
            TwilioSyncContracts.API.V1.Services.Lists.Items.Request.Create(data: data, ttl: ttl, itemTtl: itemTtl, collectionTtl: collectionTtl)
        )
    }
}
