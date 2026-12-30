public import Twilio_API_Webhooks_Types

extension Twilio.Webhooks.Path.V1.Webhooks {
    public struct AuthProfile: Sendable {
        package let contract: TwilioWebhooksContracts.API
        package let authProfileId: String
    }
}

extension Twilio.Webhooks.Path.V1.Webhooks {
    public func authProfile(_ authProfileId: String) -> Twilio.Webhooks.Path.V1.Webhooks.AuthProfile { .init(contract: contract, authProfileId: authProfileId) }
}

extension Twilio.Webhooks.Path.V1.Webhooks.AuthProfile {
    public func get() async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.AuthProfile { try await self.contract.v1.webhooks.authProfiles.get(authProfileId: self.authProfileId) }

    public func update(friendlyName: String? = nil) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.AuthProfile {
        try await self.contract.v1.webhooks.authProfiles.update(authProfileId: self.authProfileId, TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Request.Update(friendlyName: friendlyName))
    }

    public func delete() async throws(Twilio.Webhooks.Failure) { try await self.contract.v1.webhooks.authProfiles.delete(authProfileId: self.authProfileId) }
}
