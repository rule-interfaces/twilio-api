public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1 {
    public struct Porting: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V1 {
    public var porting: Twilio.Numbers.Path.V1.Porting { .init(contract: contract) }
}
