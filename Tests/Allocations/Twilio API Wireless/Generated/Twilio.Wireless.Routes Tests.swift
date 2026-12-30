#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Wireless

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioWirelessContracts.API.V1.UsageRecords.List.route", expected: 2) { Benchmark.consume(TwilioWirelessContracts.API.V1.UsageRecords.List.route) }
            Self.record("TwilioWirelessContracts.API.V1.Commands.Get.route", expected: 2) { Benchmark.consume(TwilioWirelessContracts.API.V1.Commands.Get.route) }
            Self.record("TwilioWirelessContracts.API.V1.Commands.Delete.route", expected: 2) { Benchmark.consume(TwilioWirelessContracts.API.V1.Commands.Delete.route) }
            Self.record("TwilioWirelessContracts.API.V1.Commands.List.route", expected: 2) { Benchmark.consume(TwilioWirelessContracts.API.V1.Commands.List.route) }
            Self.record("TwilioWirelessContracts.API.V1.Commands.Create.route", expected: 2) { Benchmark.consume(TwilioWirelessContracts.API.V1.Commands.Create.route) }
            Self.record("TwilioWirelessContracts.API.V1.Sims.DataSessions.List.route", expected: 3) { Benchmark.consume(TwilioWirelessContracts.API.V1.Sims.DataSessions.List.route) }
            Self.record("TwilioWirelessContracts.API.V1.Sims.UsageRecords.List.route", expected: 3) { Benchmark.consume(TwilioWirelessContracts.API.V1.Sims.UsageRecords.List.route) }
            Self.record("TwilioWirelessContracts.API.V1.Sims.List.route", expected: 2) { Benchmark.consume(TwilioWirelessContracts.API.V1.Sims.List.route) }
            Self.record("TwilioWirelessContracts.API.V1.Sims.Get.route", expected: 2) { Benchmark.consume(TwilioWirelessContracts.API.V1.Sims.Get.route) }
            Self.record("TwilioWirelessContracts.API.V1.Sims.Update.route", expected: 2) { Benchmark.consume(TwilioWirelessContracts.API.V1.Sims.Update.route) }
            Self.record("TwilioWirelessContracts.API.V1.Sims.Delete.route", expected: 2) { Benchmark.consume(TwilioWirelessContracts.API.V1.Sims.Delete.route) }
            Self.record("TwilioWirelessContracts.API.V1.RatePlans.List.route", expected: 2) { Benchmark.consume(TwilioWirelessContracts.API.V1.RatePlans.List.route) }
            Self.record("TwilioWirelessContracts.API.V1.RatePlans.Create.route", expected: 2) { Benchmark.consume(TwilioWirelessContracts.API.V1.RatePlans.Create.route) }
            Self.record("TwilioWirelessContracts.API.V1.RatePlans.Get.route", expected: 2) { Benchmark.consume(TwilioWirelessContracts.API.V1.RatePlans.Get.route) }
            Self.record("TwilioWirelessContracts.API.V1.RatePlans.Update.route", expected: 2) { Benchmark.consume(TwilioWirelessContracts.API.V1.RatePlans.Update.route) }
            Self.record("TwilioWirelessContracts.API.V1.RatePlans.Delete.route", expected: 2) { Benchmark.consume(TwilioWirelessContracts.API.V1.RatePlans.Delete.route) }
        }
    }
#endif
