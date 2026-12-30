public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V1.Voice {
    public struct Number: Sendable {
        package let contract: TwilioPricingContracts.API
        package let number: String
    }
}

extension Twilio.Pricing.Path.V1.Voice {
    public func number(_ number: String) -> Twilio.Pricing.Path.V1.Voice.Number { .init(contract: contract, number: number) }
}

extension Twilio.Pricing.Path.V1.Voice.Number {
    public func get() async throws(Twilio.Pricing.Failure) -> Twilio.Pricing.V1VoiceNumber { try await self.contract.v1.voice.numbers.get(number: self.number) }
}
