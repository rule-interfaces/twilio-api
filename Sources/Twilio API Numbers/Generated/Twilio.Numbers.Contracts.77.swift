public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public struct EndUserTypes: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public var endUserTypes: Twilio.Numbers.Path.V2.RegulatoryCompliance.EndUserTypes { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.EndUserTypes {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUserTypes.Reply.List {
        try await self.contract.v2.regulatoryCompliance.endUserTypes.list(
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUserTypes.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
