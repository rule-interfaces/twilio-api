public import Twilio

extension Twilio.Path.Account {
    public struct Usage: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var usage: Twilio.Path.Account.Usage { .init(contract: contract, accountSid: accountSid) }
}
