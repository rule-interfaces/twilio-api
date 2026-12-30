public import Twilio_API_Events_Types

extension Twilio.Events.Path.V1 {
    public struct Subscriptions: Sendable {
        package let contract: TwilioEventsContracts.API
    }
}

extension Twilio.Events.Path.V1 {
    public var subscriptions: Twilio.Events.Path.V1.Subscriptions { .init(contract: contract) }
}

extension Twilio.Events.Path.V1.Subscriptions {
    public func list(
        sinkSid: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Events.Failure) -> TwilioEventsContracts.API.V1.Subscriptions.Reply.List {
        try await self.contract.v1.subscriptions.list(TwilioEventsContracts.API.V1.Subscriptions.Request.ListQuery(sinkSid: sinkSid, pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(description: String, sinkSid: String, types: [[String: String]]) async throws(Twilio.Events.Failure) -> Twilio.Events.Subscription {
        try await self.contract.v1.subscriptions.create(TwilioEventsContracts.API.V1.Subscriptions.Request.Create(description: description, sinkSid: sinkSid, types: types))
    }
}
