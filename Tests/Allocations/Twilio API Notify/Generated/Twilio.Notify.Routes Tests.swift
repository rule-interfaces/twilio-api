#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Notify

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioNotifyContracts.API.V1.Services.Bindings.Get.route", expected: 3) { Benchmark.consume(TwilioNotifyContracts.API.V1.Services.Bindings.Get.route) }
            Self.record("TwilioNotifyContracts.API.V1.Services.Bindings.Delete.route", expected: 3) { Benchmark.consume(TwilioNotifyContracts.API.V1.Services.Bindings.Delete.route) }
            Self.record("TwilioNotifyContracts.API.V1.Services.Bindings.List.route", expected: 3) { Benchmark.consume(TwilioNotifyContracts.API.V1.Services.Bindings.List.route) }
            Self.record("TwilioNotifyContracts.API.V1.Services.Bindings.Create.route", expected: 3) { Benchmark.consume(TwilioNotifyContracts.API.V1.Services.Bindings.Create.route) }
            Self.record("TwilioNotifyContracts.API.V1.Services.CreateNotification.route", expected: 3) { Benchmark.consume(TwilioNotifyContracts.API.V1.Services.CreateNotification.route) }
            Self.record("TwilioNotifyContracts.API.V1.Services.List.route", expected: 2) { Benchmark.consume(TwilioNotifyContracts.API.V1.Services.List.route) }
            Self.record("TwilioNotifyContracts.API.V1.Services.Create.route", expected: 2) { Benchmark.consume(TwilioNotifyContracts.API.V1.Services.Create.route) }
            Self.record("TwilioNotifyContracts.API.V1.Services.Get.route", expected: 2) { Benchmark.consume(TwilioNotifyContracts.API.V1.Services.Get.route) }
            Self.record("TwilioNotifyContracts.API.V1.Services.Update.route", expected: 2) { Benchmark.consume(TwilioNotifyContracts.API.V1.Services.Update.route) }
            Self.record("TwilioNotifyContracts.API.V1.Services.Delete.route", expected: 2) { Benchmark.consume(TwilioNotifyContracts.API.V1.Services.Delete.route) }
            Self.record("TwilioNotifyContracts.API.V1.Credentials.List.route", expected: 2) { Benchmark.consume(TwilioNotifyContracts.API.V1.Credentials.List.route) }
            Self.record("TwilioNotifyContracts.API.V1.Credentials.Create.route", expected: 2) { Benchmark.consume(TwilioNotifyContracts.API.V1.Credentials.Create.route) }
            Self.record("TwilioNotifyContracts.API.V1.Credentials.Get.route", expected: 2) { Benchmark.consume(TwilioNotifyContracts.API.V1.Credentials.Get.route) }
            Self.record("TwilioNotifyContracts.API.V1.Credentials.Update.route", expected: 2) { Benchmark.consume(TwilioNotifyContracts.API.V1.Credentials.Update.route) }
            Self.record("TwilioNotifyContracts.API.V1.Credentials.Delete.route", expected: 2) { Benchmark.consume(TwilioNotifyContracts.API.V1.Credentials.Delete.route) }
        }
    }
#endif
