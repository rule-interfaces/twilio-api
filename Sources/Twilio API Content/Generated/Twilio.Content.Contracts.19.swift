public import Twilio_API_Content_Types

extension Twilio.Content.Path {
    public struct V2: Sendable {
        package let contract: TwilioContentContracts.API
    }
}

extension Twilio.Content.Path {
    public var v2: Twilio.Content.Path.V2 { .init(contract: contract) }
}
