public import Twilio_API_Events_Types

extension Twilio.Events.Path.V1 {
    public struct Types: Sendable {
        package let contract: TwilioEventsContracts.API
    }
}

extension Twilio.Events.Path.V1 {
    public var types: Twilio.Events.Path.V1.Types { .init(contract: contract) }
}

extension Twilio.Events.Path.V1.Types {
    public func list(
        schemaId: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Events.Failure) -> TwilioEventsContracts.API.V1.Types.Reply.List {
        try await self.contract.v1.types.list(TwilioEventsContracts.API.V1.Types.Request.ListQuery(schemaId: schemaId, pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
