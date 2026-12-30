public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1 {
    public struct CallerIds: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V1 {
    public var callerIds: Twilio.Numbers.Path.V1.CallerIds { .init(contract: contract) }
}
