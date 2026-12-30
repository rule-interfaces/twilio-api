public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V2.Voice {
    public struct Number: Sendable {
        package let contract: TwilioPricingContracts.API
        package let destinationNumber: String
    }
}

extension Twilio.Pricing.Path.V2.Voice {
    public func number(_ destinationNumber: String) -> Twilio.Pricing.Path.V2.Voice.Number { .init(contract: contract, destinationNumber: destinationNumber) }
}

extension Twilio.Pricing.Path.V2.Voice.Number {
    public func get(originationNumber: String? = nil) async throws(Twilio.Pricing.Failure) -> Twilio.Pricing.V2VoiceNumber {
        try await self.contract.v2.voice.numbers.get(destinationNumber: self.destinationNumber, TwilioPricingContracts.API.V2.Voice.Numbers.Request.GetQuery(originationNumber: originationNumber))
    }
}
