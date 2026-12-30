public import Twilio_API_Events_Types

extension Twilio.Events.Path.V1 {
    public struct TypeStep: Sendable {
        package let contract: TwilioEventsContracts.API
        package let type: String
    }
}

extension Twilio.Events.Path.V1 {
    public func type(_ type: String) -> Twilio.Events.Path.V1.TypeStep { .init(contract: contract, type: type) }
}

extension Twilio.Events.Path.V1.TypeStep {
    public func get() async throws(Twilio.Events.Failure) -> Twilio.Events.EventType { try await self.contract.v1.types.get(type: self.type) }
}
