public import Coder
public import IETF_RFC_3339
public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.Message {
    public struct Media: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let messageSid: String
    }
}

extension Twilio.Path.Account.Message {
    public var media: Twilio.Path.Account.Message.Media { .init(contract: contract, accountSid: accountSid, messageSid: messageSid) }
}

extension Twilio.Path.Account.Message.Media {
    public func list(
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateCreated2: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateCreated3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Messages.Media.Reply.List {
        try await self.contract.accounts.messages.media.list(
            accountSid: self.accountSid,
            messageSid: self.messageSid,
            TwilioContracts2.Accounts.Messages.Media.Request.ListQuery(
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
