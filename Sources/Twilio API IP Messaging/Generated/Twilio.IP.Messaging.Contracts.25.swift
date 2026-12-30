public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging {
    public struct Path: Sendable {
        package let contract: TwilioIPMessagingContracts.API

        public init(_ api: TwilioIPMessagingContracts.API) { contract = api }
    }
}
