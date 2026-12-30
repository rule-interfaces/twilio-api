public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562
public import Twilio_API_Webhooks_Types

extension Twilio.Webhooks.Path.V1.Webhooks {
    public struct Rule: Sendable {
        package let contract: TwilioWebhooksContracts.API
        package let ruleId: String
    }
}

extension Twilio.Webhooks.Path.V1.Webhooks {
    public func rule(_ ruleId: String) -> Twilio.Webhooks.Path.V1.Webhooks.Rule { .init(contract: contract, ruleId: ruleId) }
}

extension Twilio.Webhooks.Path.V1.Webhooks.Rule {
    public func get() async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.Rule { try await self.contract.v1.webhooks.rules.get(ruleId: self.ruleId) }

    public func update(
        _ headers: TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.UpdateHeaders,
        _ request: Twilio.Webhooks.PatchRule
    ) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.RuleOperationResponse {
        try await self.contract.v1.webhooks.rules.update(ruleId: self.ruleId, headers, request).body
    }

    public func delete(idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.RuleOperationResponse {
        try await self.contract.v1.webhooks.rules.delete(ruleId: self.ruleId, TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.DeleteHeaders(idempotencyKey: idempotencyKey)).body
    }

    public func updateReply(
        _ headers: TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.UpdateHeaders,
        _ request: Twilio.Webhooks.PatchRule
    ) async throws(Twilio.Webhooks.Failure) -> HTTP.Reply.Message<TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.UpdateHeaders, Twilio.Webhooks.RuleOperationResponse> {
        try await self.contract.v1.webhooks.rules.update(ruleId: self.ruleId, headers, request)
    }

    public func deleteReply(
        idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Twilio.Webhooks.Failure) -> HTTP.Reply.Message<TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.DeleteHeaders, Twilio.Webhooks.RuleOperationResponse> {
        try await self.contract.v1.webhooks.rules.delete(ruleId: self.ruleId, TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.DeleteHeaders(idempotencyKey: idempotencyKey))
    }
}
