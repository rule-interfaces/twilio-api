public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V1.Voice {
    public struct Countries: Sendable {
        package let contract: TwilioPricingContracts.API
    }
}

extension Twilio.Pricing.Path.V1.Voice {
    public var countries: Twilio.Pricing.Path.V1.Voice.Countries { .init(contract: contract) }
}

extension Twilio.Pricing.Path.V1.Voice.Countries {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Pricing.Failure) -> TwilioPricingContracts.API.V1.Voice.Countries.Reply.List {
        try await self.contract.v1.voice.countries.list(TwilioPricingContracts.API.V1.Voice.Countries.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
