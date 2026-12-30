#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Events

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioEventsContracts.API.V1.Types.List.route", expected: 2) { Benchmark.consume(TwilioEventsContracts.API.V1.Types.List.route) }
            Self.record("TwilioEventsContracts.API.V1.Types.Get.route", expected: 2) { Benchmark.consume(TwilioEventsContracts.API.V1.Types.Get.route) }
            Self.record("TwilioEventsContracts.API.V1.Schemas.Versions.List.route", expected: 3) { Benchmark.consume(TwilioEventsContracts.API.V1.Schemas.Versions.List.route) }
            Self.record("TwilioEventsContracts.API.V1.Schemas.Versions.Get.route", expected: 3) { Benchmark.consume(TwilioEventsContracts.API.V1.Schemas.Versions.Get.route) }
            Self.record("TwilioEventsContracts.API.V1.Schemas.Get.route", expected: 2) { Benchmark.consume(TwilioEventsContracts.API.V1.Schemas.Get.route) }
            Self.record("TwilioEventsContracts.API.V1.Sinks.Get.route", expected: 2) { Benchmark.consume(TwilioEventsContracts.API.V1.Sinks.Get.route) }
            Self.record("TwilioEventsContracts.API.V1.Sinks.Update.route", expected: 2) { Benchmark.consume(TwilioEventsContracts.API.V1.Sinks.Update.route) }
            Self.record("TwilioEventsContracts.API.V1.Sinks.Delete.route", expected: 2) { Benchmark.consume(TwilioEventsContracts.API.V1.Sinks.Delete.route) }
            Self.record("TwilioEventsContracts.API.V1.Sinks.List.route", expected: 2) { Benchmark.consume(TwilioEventsContracts.API.V1.Sinks.List.route) }
            Self.record("TwilioEventsContracts.API.V1.Sinks.Create.route", expected: 2) { Benchmark.consume(TwilioEventsContracts.API.V1.Sinks.Create.route) }
            Self.record("TwilioEventsContracts.API.V1.Sinks.Test.route", expected: 3) { Benchmark.consume(TwilioEventsContracts.API.V1.Sinks.Test.route) }
            Self.record("TwilioEventsContracts.API.V1.Sinks.Validate.route", expected: 3) { Benchmark.consume(TwilioEventsContracts.API.V1.Sinks.Validate.route) }
            Self.record("TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.List.route", expected: 3) {
                Benchmark.consume(TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.List.route)
            }
            Self.record("TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Create.route", expected: 3) {
                Benchmark.consume(TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Create.route)
            }
            Self.record("TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Get.route", expected: 3) {
                Benchmark.consume(TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Get.route)
            }
            Self.record("TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Update.route", expected: 3) {
                Benchmark.consume(TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Update.route)
            }
            Self.record("TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Delete.route", expected: 3) {
                Benchmark.consume(TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Delete.route)
            }
            Self.record("TwilioEventsContracts.API.V1.Subscriptions.List.route", expected: 2) { Benchmark.consume(TwilioEventsContracts.API.V1.Subscriptions.List.route) }
            Self.record("TwilioEventsContracts.API.V1.Subscriptions.Create.route", expected: 2) { Benchmark.consume(TwilioEventsContracts.API.V1.Subscriptions.Create.route) }
            Self.record("TwilioEventsContracts.API.V1.Subscriptions.Get.route", expected: 2) { Benchmark.consume(TwilioEventsContracts.API.V1.Subscriptions.Get.route) }
            Self.record("TwilioEventsContracts.API.V1.Subscriptions.Update.route", expected: 2) { Benchmark.consume(TwilioEventsContracts.API.V1.Subscriptions.Update.route) }
            Self.record("TwilioEventsContracts.API.V1.Subscriptions.Delete.route", expected: 2) { Benchmark.consume(TwilioEventsContracts.API.V1.Subscriptions.Delete.route) }
        }
    }
#endif
