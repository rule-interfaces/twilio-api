public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service.List {
    public struct Item: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
        package let listSid: String
        package let index: Int64
    }
}

extension Twilio.Sync.Path.V1.Service.List {
    public func item(_ index: Int64) -> Twilio.Sync.Path.V1.Service.List.Item { .init(contract: contract, serviceSid: serviceSid, listSid: listSid, index: index) }
}

extension Twilio.Sync.Path.V1.Service.List.Item {
    public func get() async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncListItem {
        try await self.contract.v1.services.lists.items.get(serviceSid: self.serviceSid, listSid: self.listSid, index: self.index).body
    }

    public func update(
        data: [String: String]? = nil,
        ttl: Int64? = nil,
        itemTtl: Int64? = nil,
        collectionTtl: Int64? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncListItem {
        try await self.contract.v1.services.lists.items.update(
            serviceSid: self.serviceSid,
            listSid: self.listSid,
            index: self.index,
            TwilioSyncContracts.API.V1.Services.Lists.Items.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioSyncContracts.API.V1.Services.Lists.Items.Request.Update(data: data, ttl: ttl, itemTtl: itemTtl, collectionTtl: collectionTtl)
        ).body
    }

    public func delete(ifMatch: String? = nil) async throws(Twilio.Sync.Failure) {
        try await self.contract.v1.services.lists.items.delete(
            serviceSid: self.serviceSid,
            listSid: self.listSid,
            index: self.index,
            TwilioSyncContracts.API.V1.Services.Lists.Items.Request.DeleteHeaders(ifMatch: ifMatch)
        )
    }

    public func getReply() async throws(Twilio.Sync.Failure) -> HTTP.Reply.Message<TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.GetHeaders, Twilio.Sync.ServiceSyncListItem> {
        try await self.contract.v1.services.lists.items.get(serviceSid: self.serviceSid, listSid: self.listSid, index: self.index)
    }

    public func updateReply(
        data: [String: String]? = nil,
        ttl: Int64? = nil,
        itemTtl: Int64? = nil,
        collectionTtl: Int64? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Sync.Failure) -> HTTP.Reply.Message<TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.UpdateHeaders, Twilio.Sync.ServiceSyncListItem> {
        try await self.contract.v1.services.lists.items.update(
            serviceSid: self.serviceSid,
            listSid: self.listSid,
            index: self.index,
            TwilioSyncContracts.API.V1.Services.Lists.Items.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioSyncContracts.API.V1.Services.Lists.Items.Request.Update(data: data, ttl: ttl, itemTtl: itemTtl, collectionTtl: collectionTtl)
        )
    }
}
