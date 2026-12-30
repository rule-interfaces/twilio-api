#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Supersim

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioSupersimContracts.API.V1.Sims.BillingPeriods.List.route", expected: 3) { Benchmark.consume(TwilioSupersimContracts.API.V1.Sims.BillingPeriods.List.route) }
            Self.record("TwilioSupersimContracts.API.V1.Sims.IpAddresses.List.route", expected: 3) { Benchmark.consume(TwilioSupersimContracts.API.V1.Sims.IpAddresses.List.route) }
            Self.record("TwilioSupersimContracts.API.V1.Sims.List.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.Sims.List.route) }
            Self.record("TwilioSupersimContracts.API.V1.Sims.Create.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.Sims.Create.route) }
            Self.record("TwilioSupersimContracts.API.V1.Sims.Get.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.Sims.Get.route) }
            Self.record("TwilioSupersimContracts.API.V1.Sims.Update.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.Sims.Update.route) }
            Self.record("TwilioSupersimContracts.API.V1.ESimProfiles.List.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.ESimProfiles.List.route) }
            Self.record("TwilioSupersimContracts.API.V1.ESimProfiles.Create.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.ESimProfiles.Create.route) }
            Self.record("TwilioSupersimContracts.API.V1.ESimProfiles.Get.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.ESimProfiles.Get.route) }
            Self.record("TwilioSupersimContracts.API.V1.Fleets.List.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.Fleets.List.route) }
            Self.record("TwilioSupersimContracts.API.V1.Fleets.Create.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.Fleets.Create.route) }
            Self.record("TwilioSupersimContracts.API.V1.Fleets.Get.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.Fleets.Get.route) }
            Self.record("TwilioSupersimContracts.API.V1.Fleets.Update.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.Fleets.Update.route) }
            Self.record("TwilioSupersimContracts.API.V1.IpCommands.List.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.IpCommands.List.route) }
            Self.record("TwilioSupersimContracts.API.V1.IpCommands.Create.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.IpCommands.Create.route) }
            Self.record("TwilioSupersimContracts.API.V1.IpCommands.Get.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.IpCommands.Get.route) }
            Self.record("TwilioSupersimContracts.API.V1.Networks.Get.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.Networks.Get.route) }
            Self.record("TwilioSupersimContracts.API.V1.Networks.List.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.Networks.List.route) }
            Self.record("TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.List.route", expected: 4) {
                Benchmark.consume(TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.List.route)
            }
            Self.record("TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Create.route", expected: 4) {
                Benchmark.consume(TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Create.route)
            }
            Self.record("TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Get.route", expected: 4) {
                Benchmark.consume(TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Get.route)
            }
            Self.record("TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Delete.route", expected: 4) {
                Benchmark.consume(TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Delete.route)
            }
            Self.record("TwilioSupersimContracts.API.V1.NetworkAccessProfiles.List.route", expected: 3) { Benchmark.consume(TwilioSupersimContracts.API.V1.NetworkAccessProfiles.List.route) }
            Self.record("TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Create.route", expected: 3) { Benchmark.consume(TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Create.route) }
            Self.record("TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Get.route", expected: 3) { Benchmark.consume(TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Get.route) }
            Self.record("TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Update.route", expected: 3) { Benchmark.consume(TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Update.route) }
            Self.record("TwilioSupersimContracts.API.V1.SettingsUpdates.List.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.SettingsUpdates.List.route) }
            Self.record("TwilioSupersimContracts.API.V1.SmsCommands.List.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.SmsCommands.List.route) }
            Self.record("TwilioSupersimContracts.API.V1.SmsCommands.Create.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.SmsCommands.Create.route) }
            Self.record("TwilioSupersimContracts.API.V1.SmsCommands.Get.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.SmsCommands.Get.route) }
            Self.record("TwilioSupersimContracts.API.V1.UsageRecords.List.route", expected: 2) { Benchmark.consume(TwilioSupersimContracts.API.V1.UsageRecords.List.route) }
        }
    }
#endif
