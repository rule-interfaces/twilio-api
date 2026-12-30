public import Twilio

extension Twilio.Path.Account.SIP.Domain.Auth {
    public struct Registrations: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let domainSid: String
    }
}

extension Twilio.Path.Account.SIP.Domain.Auth {
    public var registrations: Twilio.Path.Account.SIP.Domain.Auth.Registrations { .init(contract: contract, accountSid: accountSid, domainSid: domainSid) }
}
