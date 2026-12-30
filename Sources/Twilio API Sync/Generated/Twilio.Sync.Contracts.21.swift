public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service {
    public struct Document: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
        package let documentSid: String
    }
}

extension Twilio.Sync.Path.V1.Service {
    public func document(_ documentSid: String) -> Twilio.Sync.Path.V1.Service.Document { .init(contract: contract, serviceSid: serviceSid, documentSid: documentSid) }
}

extension Twilio.Sync.Path.V1.Service.Document {
    public func get() async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceDocument {
        try await self.contract.v1.services.documents.get(serviceSid: self.serviceSid, documentSid: self.documentSid).body
    }

    public func update(data: [String: String]? = nil, ttl: Int64? = nil, ifMatch: String? = nil) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceDocument {
        try await self.contract.v1.services.documents.update(
            serviceSid: self.serviceSid,
            documentSid: self.documentSid,
            TwilioSyncContracts.API.V1.Services.Documents.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioSyncContracts.API.V1.Services.Documents.Request.Update(data: data, ttl: ttl)
        ).body
    }

    public func delete() async throws(Twilio.Sync.Failure) { try await self.contract.v1.services.documents.delete(serviceSid: self.serviceSid, documentSid: self.documentSid) }

    public func getReply() async throws(Twilio.Sync.Failure) -> HTTP.Reply.Message<TwilioSyncContracts.API.V1.Services.Documents.Reply.GetHeaders, Twilio.Sync.ServiceDocument> {
        try await self.contract.v1.services.documents.get(serviceSid: self.serviceSid, documentSid: self.documentSid)
    }

    public func updateReply(
        data: [String: String]? = nil,
        ttl: Int64? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Sync.Failure) -> HTTP.Reply.Message<TwilioSyncContracts.API.V1.Services.Documents.Reply.UpdateHeaders, Twilio.Sync.ServiceDocument> {
        try await self.contract.v1.services.documents.update(
            serviceSid: self.serviceSid,
            documentSid: self.documentSid,
            TwilioSyncContracts.API.V1.Services.Documents.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioSyncContracts.API.V1.Services.Documents.Request.Update(data: data, ttl: ttl)
        )
    }
}
