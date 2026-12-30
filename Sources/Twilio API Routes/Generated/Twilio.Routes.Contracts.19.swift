public import Twilio_API_Routes_Types

extension Twilio.Routes.Path.V3 {
    public struct ShortCodes: Sendable {
        package let contract: TwilioRoutesContracts.API
    }
}

extension Twilio.Routes.Path.V3 {
    public var shortCodes: Twilio.Routes.Path.V3.ShortCodes { .init(contract: contract) }
}
