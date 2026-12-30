public import Twilio_API_OAuth_Types

extension Twilio.OAuth {
    public struct Path: Sendable {
        package let contract: TwilioOAuthContracts.API

        public init(_ api: TwilioOAuthContracts.API) { contract = api }
    }
}
