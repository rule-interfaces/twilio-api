public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Transcriptions: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var transcriptions: Twilio.Path.Account.Transcriptions { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.Transcriptions {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Transcriptions.Reply.List {
        try await self.contract.accounts.transcriptions.list(
            accountSid: self.accountSid,
            TwilioContracts2.Accounts.Transcriptions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
