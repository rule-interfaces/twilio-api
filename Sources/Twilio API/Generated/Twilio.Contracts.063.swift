public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.Usage {
    public struct Triggers: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account.Usage {
    public var triggers: Twilio.Path.Account.Usage.Triggers { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.Usage.Triggers {
    public func list(
        recurring: TwilioContracts2.Accounts.Usage.Triggers.Request.ListQuery.Recurring? = nil,
        triggerBy: TwilioContracts2.Accounts.Usage.Triggers.Request.ListQuery.TriggerBy? = nil,
        usageCategory: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Usage.Triggers.Reply.List {
        try await self.contract.accounts.usage.triggers.list(
            accountSid: self.accountSid,
            TwilioContracts2.Accounts.Usage.Triggers.Request.ListQuery(recurring: recurring, triggerBy: triggerBy, usageCategory: usageCategory, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        triggerValue: String,
        usageCategory: String,
        callbackMethod: TwilioContracts2.Accounts.Usage.Triggers.Request.Create.CallbackMethod? = nil,
        friendlyName: String? = nil,
        recurring: TwilioContracts2.Accounts.Usage.Triggers.Request.Create.Recurring? = nil,
        triggerBy: TwilioContracts2.Accounts.Usage.Triggers.Request.Create.TriggerBy? = nil
    ) async throws(Twilio.Failure) -> Twilio.UsageTrigger {
        try await self.contract.accounts.usage.triggers.create(
            accountSid: self.accountSid,
            TwilioContracts2.Accounts.Usage.Triggers.Request.Create(
                callbackUrl: callbackUrl,
                triggerValue: triggerValue,
                usageCategory: usageCategory,
                callbackMethod: callbackMethod,
                friendlyName: friendlyName,
                recurring: recurring,
                triggerBy: triggerBy
            )
        )
    }
}
