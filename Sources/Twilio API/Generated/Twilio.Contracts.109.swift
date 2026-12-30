public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.Queue {
    public struct Members: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let queueSid: String
    }
}

extension Twilio.Path.Account.Queue {
    public var members: Twilio.Path.Account.Queue.Members { .init(contract: contract, accountSid: accountSid, queueSid: queueSid) }
}

extension Twilio.Path.Account.Queue.Members {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Queues.Members.Reply.List {
        try await self.contract.accounts.queues.members.list(
            accountSid: self.accountSid,
            queueSid: self.queueSid,
            TwilioContracts2.Accounts.Queues.Members.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
