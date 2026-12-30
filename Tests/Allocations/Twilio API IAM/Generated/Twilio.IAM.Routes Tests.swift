#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_IAM

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioIAMContracts.API.V1.Keys.List.route", expected: 2) { Benchmark.consume(TwilioIAMContracts.API.V1.Keys.List.route) }
            Self.record("TwilioIAMContracts.API.V1.Keys.Create.route", expected: 2) { Benchmark.consume(TwilioIAMContracts.API.V1.Keys.Create.route) }
            Self.record("TwilioIAMContracts.API.V1.Keys.Get.route", expected: 2) { Benchmark.consume(TwilioIAMContracts.API.V1.Keys.Get.route) }
            Self.record("TwilioIAMContracts.API.V1.Keys.Update.route", expected: 2) { Benchmark.consume(TwilioIAMContracts.API.V1.Keys.Update.route) }
            Self.record("TwilioIAMContracts.API.V1.Keys.Delete.route", expected: 2) { Benchmark.consume(TwilioIAMContracts.API.V1.Keys.Delete.route) }
            Self.record("TwilioIAMContracts.API.V1.Roles.Permissions.List.route", expected: 3) { Benchmark.consume(TwilioIAMContracts.API.V1.Roles.Permissions.List.route) }
            Self.record("TwilioIAMContracts.API.V1.Token.Create.route", expected: 2) { Benchmark.consume(TwilioIAMContracts.API.V1.Token.Create.route) }
            Self.record("TwilioIAMContracts.API.V1.Account.OAuthApps.Update.route", expected: 2) { Benchmark.consume(TwilioIAMContracts.API.V1.Account.OAuthApps.Update.route) }
            Self.record("TwilioIAMContracts.API.V1.Account.OAuthApps.Delete.route", expected: 2) { Benchmark.consume(TwilioIAMContracts.API.V1.Account.OAuthApps.Delete.route) }
            Self.record("TwilioIAMContracts.API.V1.Account.OAuthApps.Create.route", expected: 2) { Benchmark.consume(TwilioIAMContracts.API.V1.Account.OAuthApps.Create.route) }
        }
    }
#endif
