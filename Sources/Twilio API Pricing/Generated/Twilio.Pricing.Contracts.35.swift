public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V2.Trunking {
    public struct Number: Sendable {
        package let contract: TwilioPricingContracts.API
        package let destinationNumber: String
    }
}

extension Twilio.Pricing.Path.V2.Trunking {
    public func number(_ destinationNumber: String) -> Twilio.Pricing.Path.V2.Trunking.Number { .init(contract: contract, destinationNumber: destinationNumber) }
}

extension Twilio.Pricing.Path.V2.Trunking.Number {
    public func get(originationNumber: String? = nil) async throws(Twilio.Pricing.Failure) -> Twilio.Pricing.V2TrunkingNumber {
        try await self.contract.v2.trunking.numbers.get(
            destinationNumber: self.destinationNumber,
            TwilioPricingContracts.API.V2.Trunking.Numbers.Request.GetQuery(originationNumber: originationNumber)
        )
    }
}
