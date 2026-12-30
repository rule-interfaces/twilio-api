public import Coder
public import IETF_RFC_3339
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.Conference {
    public struct Recordings: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let conferenceSid: String
    }
}

extension Twilio.Path.Account.Conference {
    public var recordings: Twilio.Path.Account.Conference.Recordings { .init(contract: contract, accountSid: accountSid, conferenceSid: conferenceSid) }
}

extension Twilio.Path.Account.Conference.Recordings {
    public func list(
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dateCreated2: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dateCreated3: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Conferences.Recordings.Reply.List {
        try await self.contract.accounts.conferences.recordings.list(
            accountSid: self.accountSid,
            conferenceSid: self.conferenceSid,
            TwilioContracts1.Accounts.Conferences.Recordings.Request.ListQuery(
                dateCreated: dateCreated,
                dateCreated2: dateCreated2,
                dateCreated3: dateCreated3,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
