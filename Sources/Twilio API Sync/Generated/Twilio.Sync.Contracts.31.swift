public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service.Map {
    public struct Items: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
        package let mapSid: String
    }
}

extension Twilio.Sync.Path.V1.Service.Map {
    public var items: Twilio.Sync.Path.V1.Service.Map.Items { .init(contract: contract, serviceSid: serviceSid, mapSid: mapSid) }
}

extension Twilio.Sync.Path.V1.Service.Map.Items {
    public func list(
        order: TwilioSyncContracts.API.V1.Services.Maps.Items.Request.ListQuery.Order? = nil,
        from: String? = nil,
        bounds: TwilioSyncContracts.API.V1.Services.Maps.Items.Request.ListQuery.Bounds? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Sync.Failure) -> TwilioSyncContracts.API.V1.Services.Maps.Items.Reply.List {
        try await self.contract.v1.services.maps.items.list(
            serviceSid: self.serviceSid,
            mapSid: self.mapSid,
            TwilioSyncContracts.API.V1.Services.Maps.Items.Request.ListQuery(order: order, from: from, bounds: bounds, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(key: String, data: [String: String], ttl: Int64? = nil, itemTtl: Int64? = nil, collectionTtl: Int64? = nil) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncMapItem {
        try await self.contract.v1.services.maps.items.create(
            serviceSid: self.serviceSid,
            mapSid: self.mapSid,
            TwilioSyncContracts.API.V1.Services.Maps.Items.Request.Create(key: key, data: data, ttl: ttl, itemTtl: itemTtl, collectionTtl: collectionTtl)
        ).body
    }

    public func createReply(
        key: String,
        data: [String: String],
        ttl: Int64? = nil,
        itemTtl: Int64? = nil,
        collectionTtl: Int64? = nil
    ) async throws(Twilio.Sync.Failure) -> HTTP.Reply.Message<TwilioSyncContracts.API.V1.Services.Maps.Items.Reply.CreateHeaders, Twilio.Sync.ServiceSyncMapItem> {
        try await self.contract.v1.services.maps.items.create(
            serviceSid: self.serviceSid,
            mapSid: self.mapSid,
            TwilioSyncContracts.API.V1.Services.Maps.Items.Request.Create(key: key, data: data, ttl: ttl, itemTtl: itemTtl, collectionTtl: collectionTtl)
        )
    }
}
