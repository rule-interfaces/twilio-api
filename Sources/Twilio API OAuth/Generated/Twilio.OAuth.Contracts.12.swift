public import Twilio_API_OAuth_Types

extension Twilio.OAuth.Path {
    public struct V2: Sendable {
        package let contract: TwilioOAuthContracts.API
    }
}

extension Twilio.OAuth.Path {
    public var v2: Twilio.OAuth.Path.V2 { .init(contract: contract) }
}
