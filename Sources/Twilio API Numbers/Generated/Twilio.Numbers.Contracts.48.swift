public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.Porting {
    public struct Portability: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V1.Porting {
    public var portability: Twilio.Numbers.Path.V1.Porting.Portability { .init(contract: contract) }
}
