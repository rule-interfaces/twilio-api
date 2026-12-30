public import Twilio_API_Webhooks_Types

extension Twilio.Webhooks {
    public struct Path: Sendable {
        package let contract: TwilioWebhooksContracts.API

        public init(_ api: TwilioWebhooksContracts.API) { contract = api }
    }
}
