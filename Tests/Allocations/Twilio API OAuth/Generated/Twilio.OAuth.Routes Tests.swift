#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_OAuth

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioOAuthContracts.API.V1.Authorize.Get.route", expected: 2) { Benchmark.consume(TwilioOAuthContracts.API.V1.Authorize.Get.route) }
            Self.record("TwilioOAuthContracts.API.V1.Token.Create.route", expected: 2) { Benchmark.consume(TwilioOAuthContracts.API.V1.Token.Create.route) }
            Self.record("TwilioOAuthContracts.API.V2.Token.Create.route", expected: 2) { Benchmark.consume(TwilioOAuthContracts.API.V2.Token.Create.route) }
            Self.record("TwilioOAuthContracts.API.V2.Authorize.Get.route", expected: 2) { Benchmark.consume(TwilioOAuthContracts.API.V2.Authorize.Get.route) }
        }
    }
#endif
