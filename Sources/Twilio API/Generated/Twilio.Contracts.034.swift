public import Twilio

extension Twilio.Path.Account.SIP.Domain.Auth {
    public struct Calls: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let domainSid: String
    }
}

extension Twilio.Path.Account.SIP.Domain.Auth {
    public var calls: Twilio.Path.Account.SIP.Domain.Auth.Calls { .init(contract: contract, accountSid: accountSid, domainSid: domainSid) }
}
