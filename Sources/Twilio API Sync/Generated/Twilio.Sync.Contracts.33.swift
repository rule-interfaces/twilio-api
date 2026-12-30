public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service.Map {
    public struct Item: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
        package let mapSid: String
        package let key: String
    }
}

extension Twilio.Sync.Path.V1.Service.Map {
    public func item(_ key: String) -> Twilio.Sync.Path.V1.Service.Map.Item { .init(contract: contract, serviceSid: serviceSid, mapSid: mapSid, key: key) }
}

extension Twilio.Sync.Path.V1.Service.Map.Item {
    public func get() async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncMapItem {
        try await self.contract.v1.services.maps.items.get(serviceSid: self.serviceSid, mapSid: self.mapSid, key: self.key).body
    }

    public func update(
        data: [String: String]? = nil,
        ttl: Int64? = nil,
        itemTtl: Int64? = nil,
        collectionTtl: Int64? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncMapItem {
        try await self.contract.v1.services.maps.items.update(
            serviceSid: self.serviceSid,
            mapSid: self.mapSid,
            key: self.key,
            TwilioSyncContracts.API.V1.Services.Maps.Items.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioSyncContracts.API.V1.Services.Maps.Items.Request.Update(data: data, ttl: ttl, itemTtl: itemTtl, collectionTtl: collectionTtl)
        ).body
    }

    public func delete(ifMatch: String? = nil) async throws(Twilio.Sync.Failure) {
        try await self.contract.v1.services.maps.items.delete(
            serviceSid: self.serviceSid,
            mapSid: self.mapSid,
            key: self.key,
            TwilioSyncContracts.API.V1.Services.Maps.Items.Request.DeleteHeaders(ifMatch: ifMatch)
        )
    }

    public func getReply() async throws(Twilio.Sync.Failure) -> HTTP.Reply.Message<TwilioSyncContracts.API.V1.Services.Maps.Items.Reply.GetHeaders, Twilio.Sync.ServiceSyncMapItem> {
        try await self.contract.v1.services.maps.items.get(serviceSid: self.serviceSid, mapSid: self.mapSid, key: self.key)
    }

    public func updateReply(
        data: [String: String]? = nil,
        ttl: Int64? = nil,
        itemTtl: Int64? = nil,
        collectionTtl: Int64? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Sync.Failure) -> HTTP.Reply.Message<TwilioSyncContracts.API.V1.Services.Maps.Items.Reply.UpdateHeaders, Twilio.Sync.ServiceSyncMapItem> {
        try await self.contract.v1.services.maps.items.update(
            serviceSid: self.serviceSid,
            mapSid: self.mapSid,
            key: self.key,
            TwilioSyncContracts.API.V1.Services.Maps.Items.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioSyncContracts.API.V1.Services.Maps.Items.Request.Update(data: data, ttl: ttl, itemTtl: itemTtl, collectionTtl: collectionTtl)
        )
    }
}
