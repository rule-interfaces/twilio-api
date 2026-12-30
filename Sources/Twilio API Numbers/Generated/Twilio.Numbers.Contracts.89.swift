public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public struct Regulation: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let sid: String
    }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public func regulation(_ sid: String) -> Twilio.Numbers.Path.V2.RegulatoryCompliance.Regulation { .init(contract: contract, sid: sid) }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Regulation {
    public func get(includeConstraints: Bool? = nil) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceRegulation {
        try await self.contract.v2.regulatoryCompliance.regulations.get(
            sid: self.sid,
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.Regulations.Request.GetQuery(includeConstraints: includeConstraints)
        )
    }
}
