public import Twilio_API_Webhooks_Types

extension Twilio.Webhooks.Path.V1 {
    public struct Webhooks: Sendable {
        package let contract: TwilioWebhooksContracts.API
    }
}

extension Twilio.Webhooks.Path.V1 {
    public var webhooks: Twilio.Webhooks.Path.V1.Webhooks { .init(contract: contract) }
}
