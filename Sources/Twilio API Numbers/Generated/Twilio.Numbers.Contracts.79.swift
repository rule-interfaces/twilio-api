public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public struct SupportingDocuments: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public var supportingDocuments: Twilio.Numbers.Path.V2.RegulatoryCompliance.SupportingDocuments { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.SupportingDocuments {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocuments.Reply.List {
        try await self.contract.v2.regulatoryCompliance.supportingDocuments.list(
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocuments.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(friendlyName: String, type: String, attributes: [String: String]? = nil) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceSupportingDocument {
        try await self.contract.v2.regulatoryCompliance.supportingDocuments.create(
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocuments.Request.Create(friendlyName: friendlyName, type: type, attributes: attributes)
        )
    }
}
