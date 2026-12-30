public import Twilio_API_Events_Types

extension Twilio.Events.Path.V1 {
    public struct Schemas: Sendable {
        package let contract: TwilioEventsContracts.API
    }
}

extension Twilio.Events.Path.V1 {
    public var schemas: Twilio.Events.Path.V1.Schemas { .init(contract: contract) }
}
