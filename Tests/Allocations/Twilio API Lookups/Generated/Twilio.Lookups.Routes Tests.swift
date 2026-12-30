#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Lookups

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioLookupsContracts.API.V1.PhoneNumbers.Get.route", expected: 2) { Benchmark.consume(TwilioLookupsContracts.API.V1.PhoneNumbers.Get.route) }
            Self.record("TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Get.route", expected: 3) { Benchmark.consume(TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Get.route) }
            Self.record("TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Create.route", expected: 3) { Benchmark.consume(TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Create.route) }
            Self.record("TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Update.route", expected: 3) { Benchmark.consume(TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Update.route) }
            Self.record("TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Delete.route", expected: 3) { Benchmark.consume(TwilioLookupsContracts.API.V2.PhoneNumbers.Overrides.Delete.route) }
            Self.record("TwilioLookupsContracts.API.V2.PhoneNumbers.Get.route", expected: 2) { Benchmark.consume(TwilioLookupsContracts.API.V2.PhoneNumbers.Get.route) }
            Self.record("TwilioLookupsContracts.API.V2.Batch.Query.Create.route", expected: 2) { Benchmark.consume(TwilioLookupsContracts.API.V2.Batch.Query.Create.route) }
            Self.record("TwilioLookupsContracts.API.V2.Jobs.Stop.Update.route", expected: 3) { Benchmark.consume(TwilioLookupsContracts.API.V2.Jobs.Stop.Update.route) }
            Self.record("TwilioLookupsContracts.API.V2.Jobs.List.route", expected: 2) { Benchmark.consume(TwilioLookupsContracts.API.V2.Jobs.List.route) }
            Self.record("TwilioLookupsContracts.API.V2.Jobs.Create.route", expected: 2) { Benchmark.consume(TwilioLookupsContracts.API.V2.Jobs.Create.route) }
            Self.record("TwilioLookupsContracts.API.V2.Jobs.Get.route", expected: 2) { Benchmark.consume(TwilioLookupsContracts.API.V2.Jobs.Get.route) }
            Self.record("TwilioLookupsContracts.API.V2.RateLimits.Fields.Bucket.Get.route", expected: 3) { Benchmark.consume(TwilioLookupsContracts.API.V2.RateLimits.Fields.Bucket.Get.route) }
            Self.record("TwilioLookupsContracts.API.V2.RateLimits.Fields.Bucket.Update.route", expected: 3) { Benchmark.consume(TwilioLookupsContracts.API.V2.RateLimits.Fields.Bucket.Update.route) }
            Self.record("TwilioLookupsContracts.API.V2.RateLimits.Fields.Bucket.Delete.route", expected: 3) { Benchmark.consume(TwilioLookupsContracts.API.V2.RateLimits.Fields.Bucket.Delete.route) }
            Self.record("TwilioLookupsContracts.API.V2.RateLimits.Get.route", expected: 2) { Benchmark.consume(TwilioLookupsContracts.API.V2.RateLimits.Get.route) }
        }
    }
#endif
