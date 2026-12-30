public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service {
    public struct List: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
        package let listSid: String
    }
}

extension Twilio.Sync.Path.V1.Service {
    public func list(_ listSid: String) -> Twilio.Sync.Path.V1.Service.List { .init(contract: contract, serviceSid: serviceSid, listSid: listSid) }
}

extension Twilio.Sync.Path.V1.Service.List {
    public func get() async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncList { try await self.contract.v1.services.lists.get(serviceSid: self.serviceSid, listSid: self.listSid) }

    public func update(ttl: Int64? = nil, collectionTtl: Int64? = nil) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncList {
        try await self.contract.v1.services.lists.update(
            serviceSid: self.serviceSid,
            listSid: self.listSid,
            TwilioSyncContracts.API.V1.Services.Lists.Request.Update(ttl: ttl, collectionTtl: collectionTtl)
        )
    }

    public func delete() async throws(Twilio.Sync.Failure) { try await self.contract.v1.services.lists.delete(serviceSid: self.serviceSid, listSid: self.listSid) }
}
