public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public struct EndUserType: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let sid: String
    }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public func endUserType(_ sid: String) -> Twilio.Numbers.Path.V2.RegulatoryCompliance.EndUserType { .init(contract: contract, sid: sid) }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.EndUserType {
    public func get() async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceEndUserType { try await self.contract.v2.regulatoryCompliance.endUserTypes.get(sid: self.sid) }
}
