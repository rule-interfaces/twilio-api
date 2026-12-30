public import Twilio_API_Events_Types

extension Twilio.Events.Path.V1 {
    public struct Subscription: Sendable {
        package let contract: TwilioEventsContracts.API
        package let subscriptionSid: String
    }
}

extension Twilio.Events.Path.V1 {
    public func subscription(_ subscriptionSid: String) -> Twilio.Events.Path.V1.Subscription { .init(contract: contract, subscriptionSid: subscriptionSid) }
}

extension Twilio.Events.Path.V1.Subscription {
    public func get() async throws(Twilio.Events.Failure) -> Twilio.Events.Subscription { try await self.contract.v1.subscriptions.get(subscriptionSid: self.subscriptionSid) }

    public func update(description: String? = nil) async throws(Twilio.Events.Failure) -> Twilio.Events.Subscription {
        try await self.contract.v1.subscriptions.update(subscriptionSid: self.subscriptionSid, TwilioEventsContracts.API.V1.Subscriptions.Request.Update(description: description))
    }

    public func delete() async throws(Twilio.Events.Failure) { try await self.contract.v1.subscriptions.delete(subscriptionSid: self.subscriptionSid) }
}
