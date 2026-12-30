public import Twilio_API_OAuth_Types

extension Twilio.OAuth.Path {
    public struct V1: Sendable {
        package let contract: TwilioOAuthContracts.API
    }
}

extension Twilio.OAuth.Path {
    public var v1: Twilio.OAuth.Path.V1 { .init(contract: contract) }
}
