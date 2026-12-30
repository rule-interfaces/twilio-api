public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.Porting.Portability {
    public struct PhoneNumber: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V1.Porting.Portability {
    public var phoneNumber: Twilio.Numbers.Path.V1.Porting.Portability.PhoneNumber { .init(contract: contract) }
}
