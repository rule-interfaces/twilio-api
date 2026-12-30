public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562
public import Twilio_API_Webhooks_Types

extension Twilio.Webhooks.Path.V1.Webhooks {
    public struct SharedKeys: Sendable {
        package let contract: TwilioWebhooksContracts.API
    }
}

extension Twilio.Webhooks.Path.V1.Webhooks {
    public var sharedKeys: Twilio.Webhooks.Path.V1.Webhooks.SharedKeys { .init(contract: contract) }
}

extension Twilio.Webhooks.Path.V1.Webhooks.SharedKeys {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.SharedKeysList {
        try await self.contract.v1.webhooks.sharedKeys.list(TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }

    public func create(friendlyName: String? = nil, idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.SharedKeyWithSecret {
        try await self.contract.v1.webhooks.sharedKeys.create(
            TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request.Create(friendlyName: friendlyName)
        ).body
    }

    public func createReply(
        friendlyName: String? = nil,
        idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Twilio.Webhooks.Failure) -> HTTP.Reply.Message<TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Reply.CreateHeaders, Twilio.Webhooks.SharedKeyWithSecret> {
        try await self.contract.v1.webhooks.sharedKeys.create(
            TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request.Create(friendlyName: friendlyName)
        )
    }
}
