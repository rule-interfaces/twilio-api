public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.Call {
    public struct Events: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let callSid: String
    }
}

extension Twilio.Path.Account.Call {
    public var events: Twilio.Path.Account.Call.Events { .init(contract: contract, accountSid: accountSid, callSid: callSid) }
}

extension Twilio.Path.Account.Call.Events {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Calls.Events.Reply.List {
        try await self.contract.accounts.calls.events.list(
            accountSid: self.accountSid,
            callSid: self.callSid,
            TwilioContracts1.Accounts.Calls.Events.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
