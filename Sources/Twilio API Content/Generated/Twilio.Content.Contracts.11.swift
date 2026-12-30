public import Twilio_API_Content_Types

extension Twilio.Content {
    public struct Path: Sendable {
        package let contract: TwilioContentContracts.API

        public init(_ api: TwilioContentContracts.API) { contract = api }
    }
}
