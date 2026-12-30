public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.Call {
    public struct UserDefinedMessageSubscriptions: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let callSid: String
    }
}

extension Twilio.Path.Account.Call {
    public var userDefinedMessageSubscriptions: Twilio.Path.Account.Call.UserDefinedMessageSubscriptions { .init(contract: contract, accountSid: accountSid, callSid: callSid) }
}

extension Twilio.Path.Account.Call.UserDefinedMessageSubscriptions {
    public func create(
        callback: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        idempotencyKey: String? = nil,
        method: TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions.Request.Create.Method? = nil
    ) async throws(Twilio.Failure) -> Twilio.CallUserDefinedMessageSubscription {
        try await self.contract.accounts.calls.userDefinedMessageSubscriptions.create(
            accountSid: self.accountSid,
            callSid: self.callSid,
            TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions.Request.Create(callback: callback, idempotencyKey: idempotencyKey, method: method)
        )
    }
}
