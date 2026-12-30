public import Twilio_API_Webhooks_Types

extension Twilio.Webhooks.Path.V1.Webhooks {
    public struct Setting: Sendable {
        package let contract: TwilioWebhooksContracts.API
        package let settingId: String
    }
}

extension Twilio.Webhooks.Path.V1.Webhooks {
    public func setting(_ settingId: String) -> Twilio.Webhooks.Path.V1.Webhooks.Setting { .init(contract: contract, settingId: settingId) }
}

extension Twilio.Webhooks.Path.V1.Webhooks.Setting {
    public func get() async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.Setting { try await self.contract.v1.webhooks.settings.get(settingId: self.settingId) }

    public func update(friendlyName: String? = nil, description: String? = nil) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.Setting {
        try await self.contract.v1.webhooks.settings.update(
            settingId: self.settingId,
            TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.Update(friendlyName: friendlyName, description: description)
        )
    }

    public func delete() async throws(Twilio.Webhooks.Failure) { try await self.contract.v1.webhooks.settings.delete(settingId: self.settingId) }
}
