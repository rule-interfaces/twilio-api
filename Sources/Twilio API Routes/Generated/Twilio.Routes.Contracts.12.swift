public import Twilio_API_Routes_Types

extension Twilio.Routes.Path.V2 {
    public struct SipDomains: Sendable {
        package let contract: TwilioRoutesContracts.API
    }
}

extension Twilio.Routes.Path.V2 {
    public var sipDomains: Twilio.Routes.Path.V2.SipDomains { .init(contract: contract) }
}
