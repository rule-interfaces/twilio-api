public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Queues: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var queues: Twilio.Path.Account.Queues { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.Queues {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Queues.Reply.List {
        try await self.contract.accounts.queues.list(accountSid: self.accountSid, TwilioContracts2.Accounts.Queues.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(friendlyName: String, maxSize: Int64? = nil) async throws(Twilio.Failure) -> Twilio.Queue {
        try await self.contract.accounts.queues.create(accountSid: self.accountSid, TwilioContracts2.Accounts.Queues.Request.Create(friendlyName: friendlyName, maxSize: maxSize))
    }
}
