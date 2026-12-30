public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562
public import Twilio_API_Webhooks_Types

extension Twilio.Webhooks.Path.V1.Webhooks {
    public struct Settings: Sendable {
        package let contract: TwilioWebhooksContracts.API
    }
}

extension Twilio.Webhooks.Path.V1.Webhooks {
    public var settings: Twilio.Webhooks.Path.V1.Webhooks.Settings { .init(contract: contract) }
}

extension Twilio.Webhooks.Path.V1.Webhooks.Settings {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        authProfileId: String? = nil,
        sharedKeyId: String? = nil,
        type: TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.ListQuery.TypeValue? = nil
    ) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.SettingsList {
        try await self.contract.v1.webhooks.settings.list(
            TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, authProfileId: authProfileId, sharedKeyId: sharedKeyId, type: type)
        )
    }

    public func create(
        auth: Twilio.Webhooks.PostAuthSetting,
        friendlyName: String? = nil,
        description: String? = nil,
        signature: Twilio.Webhooks.SignatureSetting? = nil,
        connection: Twilio.Webhooks.ConnectionSetting? = nil,
        edgeZones: Twilio.Webhooks.EdgeZones? = nil,
        idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.Setting {
        try await self.contract.v1.webhooks.settings.create(
            TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.Create(
                auth: auth,
                friendlyName: friendlyName,
                description: description,
                signature: signature,
                connection: connection,
                edgeZones: edgeZones
            )
        ).body
    }

    public func createReply(
        auth: Twilio.Webhooks.PostAuthSetting,
        friendlyName: String? = nil,
        description: String? = nil,
        signature: Twilio.Webhooks.SignatureSetting? = nil,
        connection: Twilio.Webhooks.ConnectionSetting? = nil,
        edgeZones: Twilio.Webhooks.EdgeZones? = nil,
        idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Twilio.Webhooks.Failure) -> HTTP.Reply.Message<TwilioWebhooksContracts.API.V1.Webhooks.Settings.Reply.CreateHeaders, Twilio.Webhooks.Setting> {
        try await self.contract.v1.webhooks.settings.create(
            TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.Create(
                auth: auth,
                friendlyName: friendlyName,
                description: description,
                signature: signature,
                connection: connection,
                edgeZones: edgeZones
            )
        )
    }
}
