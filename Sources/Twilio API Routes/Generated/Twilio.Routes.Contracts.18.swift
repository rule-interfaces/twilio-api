public import Twilio_API_Routes_Types

extension Twilio.Routes.Path.V3 {
    public struct PhoneNumbers: Sendable {
        package let contract: TwilioRoutesContracts.API
    }
}

extension Twilio.Routes.Path.V3 {
    public var phoneNumbers: Twilio.Routes.Path.V3.PhoneNumbers { .init(contract: contract) }
}
