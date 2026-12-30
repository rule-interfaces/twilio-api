public import Coder
public import IETF_RFC_3986
public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public struct Bundle: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let bundleSid: String
    }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public func bundle(_ bundleSid: String) -> Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle { .init(contract: contract, bundleSid: bundleSid) }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle {
    public func createClone(targetAccountSid: String, moveToDraft: Bool? = nil, friendlyName: String? = nil) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2BundleClone {
        try await self.contract.v2.regulatoryCompliance.bundles.createClone(
            bundleSid: self.bundleSid,
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.CreateClone(targetAccountSid: targetAccountSid, moveToDraft: moveToDraft, friendlyName: friendlyName)
        )
    }

    public func replaceItems(fromBundleSid: String) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceBundleReplaceItems {
        try await self.contract.v2.regulatoryCompliance.bundles.replaceItems(
            bundleSid: self.bundleSid,
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ReplaceItems(fromBundleSid: fromBundleSid)
        )
    }

    public func get() async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceBundle { try await self.contract.v2.regulatoryCompliance.bundles.get(bundleSid: self.bundleSid) }

    public func update(
        status: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.Update.Status? = nil,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        friendlyName: String? = nil,
        email: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceBundle {
        try await self.contract.v2.regulatoryCompliance.bundles.update(
            bundleSid: self.bundleSid,
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.Update(status: status, statusCallback: statusCallback, friendlyName: friendlyName, email: email)
        )
    }

    public func delete() async throws(Twilio.Numbers.Failure) { try await self.contract.v2.regulatoryCompliance.bundles.delete(bundleSid: self.bundleSid) }
}
