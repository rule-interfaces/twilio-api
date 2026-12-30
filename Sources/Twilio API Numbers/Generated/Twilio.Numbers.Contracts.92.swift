public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2 {
    public struct ShortCodes: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V2 {
    public var shortCodes: Twilio.Numbers.Path.V2.ShortCodes { .init(contract: contract) }
}
