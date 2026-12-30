#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Frontline

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioFrontlineContracts.API.V1.Users.Get.route", expected: 2) { Benchmark.consume(TwilioFrontlineContracts.API.V1.Users.Get.route) }
            Self.record("TwilioFrontlineContracts.API.V1.Users.Update.route", expected: 2) { Benchmark.consume(TwilioFrontlineContracts.API.V1.Users.Update.route) }
        }
    }
#endif
