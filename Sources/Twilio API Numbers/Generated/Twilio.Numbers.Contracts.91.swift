public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public struct SupportingDocumentType: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let sid: String
    }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public func supportingDocumentType(_ sid: String) -> Twilio.Numbers.Path.V2.RegulatoryCompliance.SupportingDocumentType { .init(contract: contract, sid: sid) }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.SupportingDocumentType {
    public func get() async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceSupportingDocumentType {
        try await self.contract.v2.regulatoryCompliance.supportingDocumentTypes.get(sid: self.sid)
    }
}
