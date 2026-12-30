public import JSON
public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.Porting.Configuration {
    public struct Webhook: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V1.Porting.Configuration {
    public var webhook: Twilio.Numbers.Path.V1.Porting.Configuration.Webhook { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V1.Porting.Configuration.Webhook {
    public func get() async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1PortingWebhookConfigurationFetch { try await self.contract.v1.porting.configuration.webhook.get() }

    public func create(_ request: JSON) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1PortingWebhookConfiguration {
        try await self.contract.v1.porting.configuration.webhook.create(request)
    }
}
