public import Coder
public import IETF_RFC_3339
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.Call {
    public struct Notifications: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let callSid: String
    }
}

extension Twilio.Path.Account.Call {
    public var notifications: Twilio.Path.Account.Call.Notifications { .init(contract: contract, accountSid: accountSid, callSid: callSid) }
}

extension Twilio.Path.Account.Call.Notifications {
    public func list(
        log: Int64? = nil,
        messageDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        messageDate2: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        messageDate3: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Calls.Notifications.Reply.List {
        try await self.contract.accounts.calls.notifications.list(
            accountSid: self.accountSid,
            callSid: self.callSid,
            TwilioContracts1.Accounts.Calls.Notifications.Request.ListQuery(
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
