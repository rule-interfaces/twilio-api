public import Twilio_API_Routes_Types

extension Twilio.Routes.Path.V2 {
    public struct Trunks: Sendable {
        package let contract: TwilioRoutesContracts.API
    }
}

extension Twilio.Routes.Path.V2 {
    public var trunks: Twilio.Routes.Path.V2.Trunks { .init(contract: contract) }
}
