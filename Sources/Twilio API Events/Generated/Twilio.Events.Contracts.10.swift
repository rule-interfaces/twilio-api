public import Twilio_API_Events_Types

extension Twilio.Events.Path {
    public struct V1: Sendable {
        package let contract: TwilioEventsContracts.API
    }
}

extension Twilio.Events.Path {
    public var v1: Twilio.Events.Path.V1 { .init(contract: contract) }
}
