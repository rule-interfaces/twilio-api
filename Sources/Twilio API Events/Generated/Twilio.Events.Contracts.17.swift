public import Twilio_API_Events_Types

extension Twilio.Events.Path.V1.Schema {
    public struct Versions: Sendable {
        package let contract: TwilioEventsContracts.API
        package let id: String
    }
}

extension Twilio.Events.Path.V1.Schema {
    public var versions: Twilio.Events.Path.V1.Schema.Versions { .init(contract: contract, id: id) }
}

extension Twilio.Events.Path.V1.Schema.Versions {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Events.Failure) -> TwilioEventsContracts.API.V1.Schemas.Versions.Reply.List {
        try await self.contract.v1.schemas.versions.list(id: self.id, TwilioEventsContracts.API.V1.Schemas.Versions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
