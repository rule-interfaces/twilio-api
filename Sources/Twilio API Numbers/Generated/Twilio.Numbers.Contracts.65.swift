public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path {
    public struct V2: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path {
    public var v2: Twilio.Numbers.Path.V2 { .init(contract: contract) }
}
