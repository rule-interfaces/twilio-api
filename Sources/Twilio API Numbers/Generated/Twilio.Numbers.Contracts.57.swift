public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1 {
    public struct SigningRequest: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V1 {
    public var signingRequest: Twilio.Numbers.Path.V1.SigningRequest { .init(contract: contract) }
}
