#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Monitor

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioMonitorContracts.API.V1.Alerts.Get.route", expected: 2) { Benchmark.consume(TwilioMonitorContracts.API.V1.Alerts.Get.route) }
            Self.record("TwilioMonitorContracts.API.V1.Alerts.List.route", expected: 2) { Benchmark.consume(TwilioMonitorContracts.API.V1.Alerts.List.route) }
            Self.record("TwilioMonitorContracts.API.V1.Events.Get.route", expected: 2) { Benchmark.consume(TwilioMonitorContracts.API.V1.Events.Get.route) }
            Self.record("TwilioMonitorContracts.API.V1.Events.List.route", expected: 2) { Benchmark.consume(TwilioMonitorContracts.API.V1.Events.List.route) }
            Self.record("TwilioMonitorContracts.API.V2.Alarms.Status.Update.route", expected: 3) { Benchmark.consume(TwilioMonitorContracts.API.V2.Alarms.Status.Update.route) }
            Self.record("TwilioMonitorContracts.API.V2.Alarms.List.route", expected: 2) { Benchmark.consume(TwilioMonitorContracts.API.V2.Alarms.List.route) }
            Self.record("TwilioMonitorContracts.API.V2.Alarms.Create.route", expected: 2) { Benchmark.consume(TwilioMonitorContracts.API.V2.Alarms.Create.route) }
            Self.record("TwilioMonitorContracts.API.V2.Alarms.Get.route", expected: 2) { Benchmark.consume(TwilioMonitorContracts.API.V2.Alarms.Get.route) }
            Self.record("TwilioMonitorContracts.API.V2.Alarms.Update.route", expected: 2) { Benchmark.consume(TwilioMonitorContracts.API.V2.Alarms.Update.route) }
            Self.record("TwilioMonitorContracts.API.V2.Alarms.Delete.route", expected: 2) { Benchmark.consume(TwilioMonitorContracts.API.V2.Alarms.Delete.route) }
        }
    }
#endif
