public import Twilio_API_Routes_Types

extension Twilio.Routes.Path {
    public struct V2: Sendable {
        package let contract: TwilioRoutesContracts.API
    }
}

extension Twilio.Routes.Path {
    public var v2: Twilio.Routes.Path.V2 { .init(contract: contract) }
}
