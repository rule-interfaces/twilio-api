public import Twilio_API_Events_Types

extension Twilio.Events.Path.V1 {
    public struct Schema: Sendable {
        package let contract: TwilioEventsContracts.API
        package let id: String
    }
}

extension Twilio.Events.Path.V1 {
    public func schema(_ id: String) -> Twilio.Events.Path.V1.Schema { .init(contract: contract, id: id) }
}

extension Twilio.Events.Path.V1.Schema {
    public func get() async throws(Twilio.Events.Failure) -> Twilio.Events.Schema { try await self.contract.v1.schemas.get(id: self.id) }
}
