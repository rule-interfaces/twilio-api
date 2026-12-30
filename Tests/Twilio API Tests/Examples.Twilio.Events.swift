import Twilio_API_Events

extension Examples {
    static let events: [String: Reading] = [
        "events_v1 events.v1.event_type": reading(Twilio.Events.EventType.self),
        "events_v1 events.v1.schema": reading(Twilio.Events.Schema.self),
        "events_v1 events.v1.schema.schema_version": reading(Twilio.Events.SchemaVersion.self),
        "events_v1 events.v1.sink": reading(Twilio.Events.Sink.self),
        "events_v1 events.v1.sink.sink_test": reading(Twilio.Events.SinkTest.self),
        "events_v1 events.v1.sink.sink_validate": reading(Twilio.Events.SinkValidate.self),
        "events_v1 events.v1.subscription.subscribed_event": reading(Twilio.Events.SubscriptionSubscribedEvent.self),
        "events_v1 events.v1.subscription": reading(Twilio.Events.Subscription.self),
    ]
}
