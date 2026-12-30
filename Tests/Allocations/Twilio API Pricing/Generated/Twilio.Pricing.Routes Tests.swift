#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Pricing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioPricingContracts.API.V1.Messaging.Countries.List.route", expected: 2) { Benchmark.consume(TwilioPricingContracts.API.V1.Messaging.Countries.List.route) }
            Self.record("TwilioPricingContracts.API.V1.Messaging.Countries.Get.route", expected: 2) { Benchmark.consume(TwilioPricingContracts.API.V1.Messaging.Countries.Get.route) }
            Self.record("TwilioPricingContracts.API.V1.PhoneNumbers.Countries.List.route", expected: 2) { Benchmark.consume(TwilioPricingContracts.API.V1.PhoneNumbers.Countries.List.route) }
            Self.record("TwilioPricingContracts.API.V1.PhoneNumbers.Countries.Get.route", expected: 2) { Benchmark.consume(TwilioPricingContracts.API.V1.PhoneNumbers.Countries.Get.route) }
            Self.record("TwilioPricingContracts.API.V1.Voice.Countries.List.route", expected: 2) { Benchmark.consume(TwilioPricingContracts.API.V1.Voice.Countries.List.route) }
            Self.record("TwilioPricingContracts.API.V1.Voice.Countries.Get.route", expected: 2) { Benchmark.consume(TwilioPricingContracts.API.V1.Voice.Countries.Get.route) }
            Self.record("TwilioPricingContracts.API.V1.Voice.Numbers.Get.route", expected: 2) { Benchmark.consume(TwilioPricingContracts.API.V1.Voice.Numbers.Get.route) }
            Self.record("TwilioPricingContracts.API.V2.Trunking.Countries.List.route", expected: 2) { Benchmark.consume(TwilioPricingContracts.API.V2.Trunking.Countries.List.route) }
            Self.record("TwilioPricingContracts.API.V2.Trunking.Countries.Get.route", expected: 2) { Benchmark.consume(TwilioPricingContracts.API.V2.Trunking.Countries.Get.route) }
            Self.record("TwilioPricingContracts.API.V2.Trunking.Numbers.Get.route", expected: 2) { Benchmark.consume(TwilioPricingContracts.API.V2.Trunking.Numbers.Get.route) }
            Self.record("TwilioPricingContracts.API.V2.Voice.Countries.List.route", expected: 2) { Benchmark.consume(TwilioPricingContracts.API.V2.Voice.Countries.List.route) }
            Self.record("TwilioPricingContracts.API.V2.Voice.Countries.Get.route", expected: 2) { Benchmark.consume(TwilioPricingContracts.API.V2.Voice.Countries.Get.route) }
            Self.record("TwilioPricingContracts.API.V2.Voice.Numbers.Get.route", expected: 2) { Benchmark.consume(TwilioPricingContracts.API.V2.Voice.Numbers.Get.route) }
        }
    }
#endif
