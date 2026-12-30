#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Accounts

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioAccountsContracts.API.V1.AuthTokens.Promote.Create.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.AuthTokens.Promote.Create.route) }
            Self.record("TwilioAccountsContracts.API.V1.AuthTokens.Secondary.Create.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.AuthTokens.Secondary.Create.route) }
            Self.record("TwilioAccountsContracts.API.V1.AuthTokens.Secondary.Delete.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.AuthTokens.Secondary.Delete.route) }
            Self.record("TwilioAccountsContracts.API.V1.ComplianceSignals.Check.Create.route", expected: 3) { Benchmark.consume(TwilioAccountsContracts.API.V1.ComplianceSignals.Check.Create.route) }
            Self.record("TwilioAccountsContracts.API.V1.Consents.Bulk.Create.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.Consents.Bulk.Create.route) }
            Self.record("TwilioAccountsContracts.API.V1.Contacts.Bulk.Create.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.Contacts.Bulk.Create.route) }
            Self.record("TwilioAccountsContracts.API.V1.Credentials.AWS.List.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.Credentials.AWS.List.route) }
            Self.record("TwilioAccountsContracts.API.V1.Credentials.AWS.Create.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.Credentials.AWS.Create.route) }
            Self.record("TwilioAccountsContracts.API.V1.Credentials.AWS.Get.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.Credentials.AWS.Get.route) }
            Self.record("TwilioAccountsContracts.API.V1.Credentials.AWS.Update.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.Credentials.AWS.Update.route) }
            Self.record("TwilioAccountsContracts.API.V1.Credentials.AWS.Delete.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.Credentials.AWS.Delete.route) }
            Self.record("TwilioAccountsContracts.API.V1.Credentials.PublicKeys.List.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.Credentials.PublicKeys.List.route) }
            Self.record("TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Create.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Create.route) }
            Self.record("TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Get.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Get.route) }
            Self.record("TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Update.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Update.route) }
            Self.record("TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Delete.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Delete.route) }
            Self.record("TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Inheritance.Get.route", expected: 2) {
                Benchmark.consume(TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Inheritance.Get.route)
            }
            Self.record("TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Inheritance.Update.route", expected: 2) {
                Benchmark.consume(TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Inheritance.Update.route)
            }
            Self.record("TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Get.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Get.route) }
            Self.record("TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Update.route", expected: 2) {
                Benchmark.consume(TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Update.route)
            }
            Self.record("TwilioAccountsContracts.API.V1.Messaging.SmsPumpingProtection.Get.route", expected: 3) {
                Benchmark.consume(TwilioAccountsContracts.API.V1.Messaging.SmsPumpingProtection.Get.route)
            }
            Self.record("TwilioAccountsContracts.API.V1.Messaging.SmsPumpingProtection.Update.route", expected: 3) {
                Benchmark.consume(TwilioAccountsContracts.API.V1.Messaging.SmsPumpingProtection.Update.route)
            }
            Self.record("TwilioAccountsContracts.API.V1.SafeList.Numbers.Get.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.SafeList.Numbers.Get.route) }
            Self.record("TwilioAccountsContracts.API.V1.SafeList.Numbers.Create.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.SafeList.Numbers.Create.route) }
            Self.record("TwilioAccountsContracts.API.V1.SafeList.Numbers.Delete.route", expected: 2) { Benchmark.consume(TwilioAccountsContracts.API.V1.SafeList.Numbers.Delete.route) }
        }
    }
#endif
