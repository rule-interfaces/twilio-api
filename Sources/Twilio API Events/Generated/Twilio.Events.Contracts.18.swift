public import Twilio_API_Events_Types

extension Twilio.Events.Path.V1.Schema {
    public struct Version: Sendable {
        package let contract: TwilioEventsContracts.API
        package let id: String
        package let schemaVersion: Int64
    }
}

extension Twilio.Events.Path.V1.Schema {
    public func version(_ schemaVersion: Int64) -> Twilio.Events.Path.V1.Schema.Version { .init(contract: contract, id: id, schemaVersion: schemaVersion) }
}

extension Twilio.Events.Path.V1.Schema.Version {
    public func get() async throws(Twilio.Events.Failure) -> Twilio.Events.SchemaVersion { try await self.contract.v1.schemas.versions.get(id: self.id, schemaVersion: self.schemaVersion) }
}
