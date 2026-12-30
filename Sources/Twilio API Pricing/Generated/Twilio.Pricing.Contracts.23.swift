public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V1.PhoneNumbers {
    public struct Countries: Sendable {
        package let contract: TwilioPricingContracts.API
    }
}

extension Twilio.Pricing.Path.V1.PhoneNumbers {
    public var countries: Twilio.Pricing.Path.V1.PhoneNumbers.Countries { .init(contract: contract) }
}

extension Twilio.Pricing.Path.V1.PhoneNumbers.Countries {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Pricing.Failure) -> TwilioPricingContracts.API.V1.PhoneNumbers.Countries.Reply.List {
        try await self.contract.v1.phoneNumbers.countries.list(TwilioPricingContracts.API.V1.PhoneNumbers.Countries.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
