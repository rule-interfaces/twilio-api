public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service.Document {
    public struct Permissions: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
        package let documentSid: String
    }
}

extension Twilio.Sync.Path.V1.Service.Document {
    public var permissions: Twilio.Sync.Path.V1.Service.Document.Permissions { .init(contract: contract, serviceSid: serviceSid, documentSid: documentSid) }
}

extension Twilio.Sync.Path.V1.Service.Document.Permissions {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Sync.Failure) -> TwilioSyncContracts.API.V1.Services.Documents.Permissions.Reply.List {
        try await self.contract.v1.services.documents.permissions.list(
            serviceSid: self.serviceSid,
            documentSid: self.documentSid,
            TwilioSyncContracts.API.V1.Services.Documents.Permissions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
