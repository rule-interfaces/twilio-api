public import Twilio_API_Events_Types

extension Twilio.Events.Path.V1.Subscription {
    public struct SubscribedEvent: Sendable {
        package let contract: TwilioEventsContracts.API
        package let subscriptionSid: String
        package let type: String
    }
}

extension Twilio.Events.Path.V1.Subscription {
    public func subscribedEvent(_ type: String) -> Twilio.Events.Path.V1.Subscription.SubscribedEvent { .init(contract: contract, subscriptionSid: subscriptionSid, type: type) }
}

extension Twilio.Events.Path.V1.Subscription.SubscribedEvent {
    public func get() async throws(Twilio.Events.Failure) -> Twilio.Events.SubscriptionSubscribedEvent {
        try await self.contract.v1.subscriptions.subscribedEvents.get(subscriptionSid: self.subscriptionSid, type: self.type)
    }

    public func update(schemaVersion: Int64? = nil) async throws(Twilio.Events.Failure) -> Twilio.Events.SubscriptionSubscribedEvent {
        try await self.contract.v1.subscriptions.subscribedEvents.update(
            subscriptionSid: self.subscriptionSid,
            type: self.type,
            TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Request.Update(schemaVersion: schemaVersion)
        )
    }

    public func delete() async throws(Twilio.Events.Failure) { try await self.contract.v1.subscriptions.subscribedEvents.delete(subscriptionSid: self.subscriptionSid, type: self.type) }
}
