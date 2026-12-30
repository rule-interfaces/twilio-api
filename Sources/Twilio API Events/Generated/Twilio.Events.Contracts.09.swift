public import Twilio_API_Events_Types

extension Twilio.Events {
    public struct Path: Sendable {
        package let contract: TwilioEventsContracts.API

        public init(_ api: TwilioEventsContracts.API) { contract = api }
    }
}
