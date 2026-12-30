public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.Usage {
    public struct Trigger: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.Usage {
    public func trigger(_ sid: String) -> Twilio.Path.Account.Usage.Trigger { .init(contract: contract, accountSid: accountSid, sid: sid) }
}

extension Twilio.Path.Account.Usage.Trigger {
    public func get() async throws(Twilio.Failure) -> Twilio.UsageTrigger { try await self.contract.accounts.usage.triggers.get(accountSid: self.accountSid, sid: self.sid) }

    public func update(
        callbackMethod: TwilioContracts2.Accounts.Usage.Triggers.Request.Update.CallbackMethod? = nil,
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        friendlyName: String? = nil
    ) async throws(Twilio.Failure) -> Twilio.UsageTrigger {
        try await self.contract.accounts.usage.triggers.update(
            accountSid: self.accountSid,
            sid: self.sid,
            TwilioContracts2.Accounts.Usage.Triggers.Request.Update(callbackMethod: callbackMethod, callbackUrl: callbackUrl, friendlyName: friendlyName)
        )
    }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.usage.triggers.delete(accountSid: self.accountSid, sid: self.sid) }
}
