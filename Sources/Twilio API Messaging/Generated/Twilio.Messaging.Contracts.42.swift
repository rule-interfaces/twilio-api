public import Twilio_API_Messaging_Types

extension Twilio.Messaging {
    public struct Path: Sendable {
        package let contract: TwilioMessagingContracts.API

        public init(_ api: TwilioMessagingContracts.API) { contract = api }
    }
}
