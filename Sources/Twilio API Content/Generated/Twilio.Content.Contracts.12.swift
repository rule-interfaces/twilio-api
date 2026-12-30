public import Twilio_API_Content_Types

extension Twilio.Content.Path {
    public struct V1: Sendable {
        package let contract: TwilioContentContracts.API
    }
}

extension Twilio.Content.Path {
    public var v1: Twilio.Content.Path.V1 { .init(contract: contract) }
}
