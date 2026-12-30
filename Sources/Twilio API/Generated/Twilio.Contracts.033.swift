public import Twilio

extension Twilio.Path.Account.SIP.Domain {
    public struct Auth: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let domainSid: String
    }
}

extension Twilio.Path.Account.SIP.Domain {
    public var auth: Twilio.Path.Account.SIP.Domain.Auth { .init(contract: contract, accountSid: accountSid, domainSid: domainSid) }
}
