public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle {
    public struct Evaluation: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let bundleSid: String
        package let sid: String
    }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle {
    public func evaluation(_ sid: String) -> Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle.Evaluation { .init(contract: contract, bundleSid: bundleSid, sid: sid) }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle.Evaluation {
    public func get() async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceBundleEvaluation {
        try await self.contract.v2.regulatoryCompliance.bundles.evaluations.get(bundleSid: self.bundleSid, sid: self.sid)
    }
}
