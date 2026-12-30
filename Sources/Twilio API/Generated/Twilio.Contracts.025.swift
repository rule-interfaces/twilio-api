public import Twilio

extension Twilio.Path.Account {
    public struct SMS: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var sms: Twilio.Path.Account.SMS { .init(contract: contract, accountSid: accountSid) }
}
