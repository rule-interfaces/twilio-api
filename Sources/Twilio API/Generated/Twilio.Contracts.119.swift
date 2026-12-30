public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.Recording.AddOnResult {
    public struct Payloads: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let recordingSid: String
        package let addOnResultSid: String
    }
}

extension Twilio.Path.Account.Recording.AddOnResult {
    public var payloads: Twilio.Path.Account.Recording.AddOnResult.Payloads { .init(contract: contract, accountSid: accountSid, recordingSid: recordingSid, addOnResultSid: addOnResultSid) }
}

extension Twilio.Path.Account.Recording.AddOnResult.Payloads {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Reply.List {
        try await self.contract.accounts.recordings.addOnResults.payloads.list(
            accountSid: self.accountSid,
            recordingSid: self.recordingSid,
            addOnResultSid: self.addOnResultSid,
            TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
