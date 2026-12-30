public import Coder
public import IETF_RFC_3339
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Conferences: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var conferences: Twilio.Path.Account.Conferences { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.Conferences {
    public func list(
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dateCreated2: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dateCreated3: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dateUpdated2: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        dateUpdated3: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        friendlyName: String? = nil,
        status: TwilioContracts1.Accounts.Conferences.Request.ListQuery.Status? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Conferences.Reply.List {
        try await self.contract.accounts.conferences.list(
            accountSid: self.accountSid,
            TwilioContracts1.Accounts.Conferences.Request.ListQuery(
                dateCreated: dateCreated,
                dateCreated2: dateCreated2,
                dateCreated3: dateCreated3,
                dateUpdated: dateUpdated,
                dateUpdated2: dateUpdated2,
                dateUpdated3: dateUpdated3,
                friendlyName: friendlyName,
                status: status,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
