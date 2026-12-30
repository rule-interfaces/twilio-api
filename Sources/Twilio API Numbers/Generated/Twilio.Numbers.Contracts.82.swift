public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle {
    public struct Copies: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let bundleSid: String
    }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle {
    public var copies: Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle.Copies { .init(contract: contract, bundleSid: bundleSid) }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle.Copies {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Copies.Reply.List {
        try await self.contract.v2.regulatoryCompliance.bundles.copies.list(
            bundleSid: self.bundleSid,
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Copies.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(friendlyName: String? = nil) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceBundleCopy {
        try await self.contract.v2.regulatoryCompliance.bundles.copies.create(
            bundleSid: self.bundleSid,
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Copies.Request.Create(friendlyName: friendlyName)
        )
    }
}
