public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle {
    public struct Evaluations: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let bundleSid: String
    }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle {
    public var evaluations: Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle.Evaluations { .init(contract: contract, bundleSid: bundleSid) }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle.Evaluations {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Evaluations.Reply.List {
        try await self.contract.v2.regulatoryCompliance.bundles.evaluations.list(
            bundleSid: self.bundleSid,
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Evaluations.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create() async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceBundleEvaluation {
        try await self.contract.v2.regulatoryCompliance.bundles.evaluations.create(bundleSid: self.bundleSid)
    }
}
