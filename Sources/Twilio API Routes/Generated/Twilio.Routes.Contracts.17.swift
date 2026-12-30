public import Twilio_API_Routes_Types

extension Twilio.Routes.Path {
    public struct V3: Sendable {
        package let contract: TwilioRoutesContracts.API
    }
}

extension Twilio.Routes.Path {
    public var v3: Twilio.Routes.Path.V3 { .init(contract: contract) }
}
