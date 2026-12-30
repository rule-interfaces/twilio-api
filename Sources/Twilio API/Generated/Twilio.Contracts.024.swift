public import Coder
public import IETF_RFC_3339
public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Recordings: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var recordings: Twilio.Path.Account.Recordings { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.Recordings {
    public func list(
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateCreated2: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateCreated3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        callSid: String? = nil,
        conferenceSid: String? = nil,
        includeSoftDeleted: Bool? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Recordings.Reply.List {
        try await self.contract.accounts.recordings.list(
            accountSid: self.accountSid,
            TwilioContracts2.Accounts.Recordings.Request.ListQuery(
                dateCreated: dateCreated,
                dateCreated2: dateCreated2,
                dateCreated3: dateCreated3,
                callSid: callSid,
                conferenceSid: conferenceSid,
                includeSoftDeleted: includeSoftDeleted,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
