public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle {
    public struct ItemAssignments: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let bundleSid: String
    }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle {
    public var itemAssignments: Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle.ItemAssignments { .init(contract: contract, bundleSid: bundleSid) }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Bundle.ItemAssignments {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Reply.List {
        try await self.contract.v2.regulatoryCompliance.bundles.itemAssignments.list(
            bundleSid: self.bundleSid,
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(objectSid: String) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceBundleItemAssignment {
        try await self.contract.v2.regulatoryCompliance.bundles.itemAssignments.create(
            bundleSid: self.bundleSid,
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Request.Create(objectSid: objectSid)
        )
    }
}
