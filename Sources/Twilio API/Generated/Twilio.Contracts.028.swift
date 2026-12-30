public import Twilio

extension Twilio.Path.Account {
    public struct SIP: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var sip: Twilio.Path.Account.SIP { .init(contract: contract, accountSid: accountSid) }
}
