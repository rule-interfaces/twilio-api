public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public struct Regulations: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance {
    public var regulations: Twilio.Numbers.Path.V2.RegulatoryCompliance.Regulations { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V2.RegulatoryCompliance.Regulations {
    public func list(
        endUserType: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Regulations.Request.ListQuery.EndUserType? = nil,
        isoCountry: String? = nil,
        numberType: String? = nil,
        includeConstraints: Bool? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V2.RegulatoryCompliance.Regulations.Reply.List {
        try await self.contract.v2.regulatoryCompliance.regulations.list(
            TwilioNumbersContracts.API.V2.RegulatoryCompliance.Regulations.Request.ListQuery(
                endUserType: endUserType,
                isoCountry: isoCountry,
                numberType: numberType,
                includeConstraints: includeConstraints,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
