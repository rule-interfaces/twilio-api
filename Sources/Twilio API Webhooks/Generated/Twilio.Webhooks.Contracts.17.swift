public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Webhooks_Types

extension Twilio.Webhooks.Path.V1.Webhooks {
    public struct Rules: Sendable {
        package let contract: TwilioWebhooksContracts.API
    }
}

extension Twilio.Webhooks.Path.V1.Webhooks {
    public var rules: Twilio.Webhooks.Path.V1.Webhooks.Rules { .init(contract: contract) }
}

extension Twilio.Webhooks.Path.V1.Webhooks.Rules {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil, settingId: String? = nil) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.RulesList {
        try await self.contract.v1.webhooks.rules.list(TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, settingId: settingId))
    }

    public func create(
        _ headers: TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.CreateHeaders,
        _ request: Twilio.Webhooks.PostRule
    ) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.RuleOperationResponse {
        try await self.contract.v1.webhooks.rules.create(headers, request).body
    }

    public func createReply(
        _ headers: TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.CreateHeaders,
        _ request: Twilio.Webhooks.PostRule
    ) async throws(Twilio.Webhooks.Failure) -> HTTP.Reply.Message<TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.CreateHeaders, Twilio.Webhooks.RuleOperationResponse> {
        try await self.contract.v1.webhooks.rules.create(headers, request)
    }
}
