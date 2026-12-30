public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Keys: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var keys: Twilio.Path.Account.Keys { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.Keys {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Keys.Reply.List {
        try await self.contract.accounts.keys.list(accountSid: self.accountSid, TwilioContracts1.Accounts.Keys.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(friendlyName: String? = nil) async throws(Twilio.Failure) -> Twilio.NewKey {
        try await self.contract.accounts.keys.create(accountSid: self.accountSid, TwilioContracts1.Accounts.Keys.Request.Create(friendlyName: friendlyName))
    }
}
