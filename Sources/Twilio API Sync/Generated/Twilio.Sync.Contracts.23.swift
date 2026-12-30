public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service.Document {
    public struct Permission: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
        package let documentSid: String
        package let identity: String
    }
}

extension Twilio.Sync.Path.V1.Service.Document {
    public func permission(_ identity: String) -> Twilio.Sync.Path.V1.Service.Document.Permission { .init(contract: contract, serviceSid: serviceSid, documentSid: documentSid, identity: identity) }
}

extension Twilio.Sync.Path.V1.Service.Document.Permission {
    public func get() async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceDocumentPermission {
        try await self.contract.v1.services.documents.permissions.get(serviceSid: self.serviceSid, documentSid: self.documentSid, identity: self.identity)
    }

    public func update(read: Bool, write: Bool, manage: Bool) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceDocumentPermission {
        try await self.contract.v1.services.documents.permissions.update(
            serviceSid: self.serviceSid,
            documentSid: self.documentSid,
            identity: self.identity,
            TwilioSyncContracts.API.V1.Services.Documents.Permissions.Request.Update(read: read, write: write, manage: manage)
        )
    }

    public func delete() async throws(Twilio.Sync.Failure) {
        try await self.contract.v1.services.documents.permissions.delete(serviceSid: self.serviceSid, documentSid: self.documentSid, identity: self.identity)
    }
}
