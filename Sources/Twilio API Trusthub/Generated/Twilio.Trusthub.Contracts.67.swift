public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct SupportingDocument: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let sid: String
    }
}

extension Twilio.Trusthub.Path.V1 {
    public func supportingDocument(_ sid: String) -> Twilio.Trusthub.Path.V1.SupportingDocument { .init(contract: contract, sid: sid) }
}

extension Twilio.Trusthub.Path.V1.SupportingDocument {
    public func get() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.SupportingDocument { try await self.contract.v1.supportingDocuments.get(sid: self.sid) }

    public func update(friendlyName: String? = nil, attributes: [String: String]? = nil) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.SupportingDocument {
        try await self.contract.v1.supportingDocuments.update(sid: self.sid, TwilioTrusthubContracts.API.V1.SupportingDocuments.Request.Update(friendlyName: friendlyName, attributes: attributes))
    }

    public func delete() async throws(Twilio.Trusthub.Failure) { try await self.contract.v1.supportingDocuments.delete(sid: self.sid) }
}
