public import Twilio_API_Events_Types

extension Twilio.Events.Path.V1 {
    public struct Sinks: Sendable {
        package let contract: TwilioEventsContracts.API
    }
}

extension Twilio.Events.Path.V1 {
    public var sinks: Twilio.Events.Path.V1.Sinks { .init(contract: contract) }
}

extension Twilio.Events.Path.V1.Sinks {
    public func list(
        inUse: Bool? = nil,
        status: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Events.Failure) -> TwilioEventsContracts.API.V1.Sinks.Reply.List {
        try await self.contract.v1.sinks.list(TwilioEventsContracts.API.V1.Sinks.Request.ListQuery(inUse: inUse, status: status, pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        description: String,
        sinkConfiguration: [String: String],
        sinkType: TwilioEventsContracts.API.V1.Sinks.Request.Create.SinkType
    ) async throws(Twilio.Events.Failure) -> Twilio.Events.Sink {
        try await self.contract.v1.sinks.create(TwilioEventsContracts.API.V1.Sinks.Request.Create(description: description, sinkConfiguration: sinkConfiguration, sinkType: sinkType))
    }
}
