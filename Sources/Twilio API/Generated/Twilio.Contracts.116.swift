public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.Recording {
    public struct AddOnResults: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let recordingSid: String
    }
}

extension Twilio.Path.Account.Recording {
    public var addOnResults: Twilio.Path.Account.Recording.AddOnResults { .init(contract: contract, accountSid: accountSid, recordingSid: recordingSid) }
}

extension Twilio.Path.Account.Recording.AddOnResults {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Recordings.AddOnResults.Reply.List {
        try await self.contract.accounts.recordings.addOnResults.list(
            accountSid: self.accountSid,
            recordingSid: self.recordingSid,
            TwilioContracts2.Accounts.Recordings.AddOnResults.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
