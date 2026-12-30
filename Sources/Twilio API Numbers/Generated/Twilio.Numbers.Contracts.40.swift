public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path {
    public struct V1: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path {
    public var v1: Twilio.Numbers.Path.V1 { .init(contract: contract) }
}
