public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle {
    public struct ItemAssignment: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let bundleSid: String
        package let sid: String
    }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle {
    public func itemAssignment(_ sid: String) -> Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle.ItemAssignment { .init(contract: contract, bundleSid: bundleSid, sid: sid) }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle.ItemAssignment {
    public func get() async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceBundleItemAssignment {
        try await self.contract.v2.regulatoryCompliance.bundles.itemAssignments.get(bundleSid: self.bundleSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Numbers.Failure) { try await self.contract.v2.regulatoryCompliance.bundles.itemAssignments.delete(bundleSid: self.bundleSid, sid: self.sid) }
}
