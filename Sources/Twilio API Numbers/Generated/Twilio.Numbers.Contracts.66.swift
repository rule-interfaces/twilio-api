public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2 {
    public struct HostedNumber: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V2 {
    public var hostedNumber: Twilio.Numbers.Path.V2.HostedNumber { .init(contract: contract) }
}
