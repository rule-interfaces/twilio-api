public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct SupportingDocumentType: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let sid: String
    }
}

extension Twilio.Trusthub.Path.V1 {
    public func supportingDocumentType(_ sid: String) -> Twilio.Trusthub.Path.V1.SupportingDocumentType { .init(contract: contract, sid: sid) }
}

extension Twilio.Trusthub.Path.V1.SupportingDocumentType {
    public func get() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.SupportingDocumentType { try await self.contract.v1.supportingDocumentTypes.get(sid: self.sid) }
}
