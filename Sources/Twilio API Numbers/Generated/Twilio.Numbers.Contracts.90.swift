public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public struct SupportingDocument: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let sid: String
    }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public func supportingDocument(_ sid: String) -> Twilio.Numbers.Path.V2.RegulatoryCompliance.SupportingDocument { .init(contract: contract, sid: sid) }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.SupportingDocument {
    public func get() async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceSupportingDocument {
        try await self.contract.v2.regulatoryCompliance.supportingDocuments.get(sid: self.sid)
    }

    public func update(friendlyName: String? = nil, attributes: [String: String]? = nil) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceSupportingDocument {
        try await self.contract.v2.regulatoryCompliance.supportingDocuments.update(
            sid: self.sid,
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocuments.Request.Update(friendlyName: friendlyName, attributes: attributes)
        )
    }

    public func delete() async throws(Twilio.Numbers.Failure) { try await self.contract.v2.regulatoryCompliance.supportingDocuments.delete(sid: self.sid) }
}
