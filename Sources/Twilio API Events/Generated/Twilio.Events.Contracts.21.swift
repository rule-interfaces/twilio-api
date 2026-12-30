public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Events_Types

extension Twilio.Events.Path.V1.Subscription {
    public struct SubscribedEvents: Sendable {
        package let contract: TwilioEventsContracts.API
        package let subscriptionSid: String
    }
}

extension Twilio.Events.Path.V1.Subscription {
    public var subscribedEvents: Twilio.Events.Path.V1.Subscription.SubscribedEvents { .init(contract: contract, subscriptionSid: subscriptionSid) }
}

extension Twilio.Events.Path.V1.Subscription.SubscribedEvents {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Events.Failure) -> TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Reply.List {
        try await self.contract.v1.subscriptions.subscribedEvents.list(
            subscriptionSid: self.subscriptionSid,
            TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(type: String, schemaVersion: Int64? = nil) async throws(Twilio.Events.Failure) -> Twilio.Events.SubscriptionSubscribedEvent {
        try await self.contract.v1.subscriptions.subscribedEvents.create(
            subscriptionSid: self.subscriptionSid,
            TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Request.Create(type: type, schemaVersion: schemaVersion)
        ).body
    }

    public func createReply(type: String, schemaVersion: Int64? = nil) async throws(Twilio.Events.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Events.SubscriptionSubscribedEvent> {
        try await self.contract.v1.subscriptions.subscribedEvents.create(
            subscriptionSid: self.subscriptionSid,
            TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Request.Create(type: type, schemaVersion: schemaVersion)
        )
    }
}
