public import Coder
public import IETF_RFC_3339
public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Notifications: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var notifications: Twilio.Path.Account.Notifications { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.Notifications {
    public func list(
        log: Int64? = nil,
        messageDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        messageDate2: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        messageDate3: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Notifications.Reply.List {
        try await self.contract.accounts.notifications.list(
            accountSid: self.accountSid,
            TwilioContracts2.Accounts.Notifications.Request.ListQuery(
                log: log,
                messageDate: messageDate,
                messageDate2: messageDate2,
                messageDate3: messageDate3,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
