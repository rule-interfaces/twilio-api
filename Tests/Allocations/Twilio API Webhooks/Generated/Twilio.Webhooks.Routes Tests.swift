#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Webhooks

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.List.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.List.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Create.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Create.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Get.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Get.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Update.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Update.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Delete.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Delete.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.List.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.List.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Create.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Create.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Get.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Get.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Update.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Update.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Delete.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Delete.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.Settings.List.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.Settings.List.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.Settings.Create.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.Settings.Create.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.Settings.Get.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.Settings.Get.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.Settings.Update.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.Settings.Update.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.Settings.Delete.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.Settings.Delete.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.Rules.List.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.Rules.List.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.Rules.Create.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.Rules.Create.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.Rules.Get.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.Rules.Get.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.Rules.Update.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.Rules.Update.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.Rules.Delete.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.Rules.Delete.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.Operations.List.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.Operations.List.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.Operations.Get.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.Operations.Get.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.Tests.Create.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.Tests.Create.route) }
            Self.record("TwilioWebhooksContracts.API.V1.Webhooks.EdgeZones.List.route", expected: 2) { Benchmark.consume(TwilioWebhooksContracts.API.V1.Webhooks.EdgeZones.List.route) }
        }
    }
#endif
