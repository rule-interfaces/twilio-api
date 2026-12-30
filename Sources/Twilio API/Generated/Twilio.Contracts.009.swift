public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct AvailablePhoneNumbers: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var availablePhoneNumbers: Twilio.Path.Account.AvailablePhoneNumbers { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.AvailablePhoneNumbers {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.AvailablePhoneNumbers.Reply.List {
        try await self.contract.accounts.availablePhoneNumbers.list(
            accountSid: self.accountSid,
            TwilioContracts1.Accounts.AvailablePhoneNumbers.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
