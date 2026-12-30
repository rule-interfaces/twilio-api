#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioContracts.API.Accounts.List.route", expected: 2) { Benchmark.consume(TwilioContracts.API.Accounts.List.route) }
            Self.record("TwilioContracts.API.Accounts.Create.route", expected: 2) { Benchmark.consume(TwilioContracts.API.Accounts.Create.route) }
            Self.record("TwilioContracts.API.Accounts.CreateToken.route", expected: 3) { Benchmark.consume(TwilioContracts.API.Accounts.CreateToken.route) }
            Self.record("TwilioContracts.API.Accounts.Get.route", expected: 2) { Benchmark.consume(TwilioContracts.API.Accounts.Get.route) }
            Self.record("TwilioContracts.API.Accounts.Update.route", expected: 2) { Benchmark.consume(TwilioContracts.API.Accounts.Update.route) }
        }
    }
#endif
