public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public struct SupportingDocumentTypes: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public var supportingDocumentTypes: Twilio.Numbers.Path.V2.RegulatoryCompliance.SupportingDocumentTypes { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.SupportingDocumentTypes {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocumentTypes.Reply.List {
        try await self.contract.v2.regulatoryCompliance.supportingDocumentTypes.list(
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocumentTypes.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
