public import Twilio_API_Webhooks_Types

extension Twilio.Webhooks.Path {
    public struct V1: Sendable {
        package let contract: TwilioWebhooksContracts.API
    }
}

extension Twilio.Webhooks.Path {
    public var v1: Twilio.Webhooks.Path.V1 { .init(contract: contract) }
}
