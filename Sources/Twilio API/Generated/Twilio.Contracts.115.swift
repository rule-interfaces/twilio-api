public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.Recording {
    public struct Transcriptions: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let recordingSid: String
    }
}

extension Twilio.Path.Account.Recording {
    public var transcriptions: Twilio.Path.Account.Recording.Transcriptions { .init(contract: contract, accountSid: accountSid, recordingSid: recordingSid) }
}

extension Twilio.Path.Account.Recording.Transcriptions {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Recordings.Transcriptions.Reply.List {
        try await self.contract.accounts.recordings.transcriptions.list(
            accountSid: self.accountSid,
            recordingSid: self.recordingSid,
            TwilioContracts2.Accounts.Recordings.Transcriptions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
