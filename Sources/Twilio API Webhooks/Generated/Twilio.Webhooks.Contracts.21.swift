public import Twilio_API_Webhooks_Types

extension Twilio.Webhooks.Path.V1.Webhooks {
    public struct SharedKey: Sendable {
        package let contract: TwilioWebhooksContracts.API
        package let sharedKeyId: String
    }
}

extension Twilio.Webhooks.Path.V1.Webhooks {
    public func sharedKey(_ sharedKeyId: String) -> Twilio.Webhooks.Path.V1.Webhooks.SharedKey { .init(contract: contract, sharedKeyId: sharedKeyId) }
}

extension Twilio.Webhooks.Path.V1.Webhooks.SharedKey {
    public func get() async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.SharedKey { try await self.contract.v1.webhooks.sharedKeys.get(sharedKeyId: self.sharedKeyId) }

    public func update(friendlyName: String? = nil) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.SharedKey {
        try await self.contract.v1.webhooks.sharedKeys.update(sharedKeyId: self.sharedKeyId, TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request.Update(friendlyName: friendlyName))
    }

    public func delete() async throws(Twilio.Webhooks.Failure) { try await self.contract.v1.webhooks.sharedKeys.delete(sharedKeyId: self.sharedKeyId) }
}
