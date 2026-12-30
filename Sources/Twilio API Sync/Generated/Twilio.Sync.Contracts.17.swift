public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service {
    public struct Documents: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Sync.Path.V1.Service {
    public var documents: Twilio.Sync.Path.V1.Service.Documents { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Sync.Path.V1.Service.Documents {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Sync.Failure) -> TwilioSyncContracts.API.V1.Services.Documents.Reply.List {
        try await self.contract.v1.services.documents.list(
            serviceSid: self.serviceSid,
            TwilioSyncContracts.API.V1.Services.Documents.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(uniqueName: String? = nil, data: [String: String]? = nil, ttl: Int64? = nil) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceDocument {
        try await self.contract.v1.services.documents.create(
            serviceSid: self.serviceSid,
            TwilioSyncContracts.API.V1.Services.Documents.Request.Create(uniqueName: uniqueName, data: data, ttl: ttl)
        ).body
    }

    public func createReply(
        uniqueName: String? = nil,
        data: [String: String]? = nil,
        ttl: Int64? = nil
    ) async throws(Twilio.Sync.Failure) -> HTTP.Reply.Message<TwilioSyncContracts.API.V1.Services.Documents.Reply.CreateHeaders, Twilio.Sync.ServiceDocument> {
        try await self.contract.v1.services.documents.create(serviceSid: self.serviceSid, TwilioSyncContracts.API.V1.Services.Documents.Request.Create(uniqueName: uniqueName, data: data, ttl: ttl))
    }
}
