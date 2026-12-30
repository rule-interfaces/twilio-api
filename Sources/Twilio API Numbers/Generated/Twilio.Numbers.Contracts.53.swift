public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.Porting.Configuration {
    public struct WebhookStep: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let webhookType: String
    }
}

extension Twilio.Numbers.Path.V1.Porting.Configuration {
    public func webhook(_ webhookType: String) -> Twilio.Numbers.Path.V1.Porting.Configuration.WebhookStep { .init(contract: contract, webhookType: webhookType) }
}

extension Twilio.Numbers.Path.V1.Porting.Configuration.WebhookStep {
    public func delete() async throws(Twilio.Numbers.Failure) { try await self.contract.v1.porting.configuration.webhook.delete(webhookType: self.webhookType) }
}
