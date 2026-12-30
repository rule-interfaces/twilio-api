#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Trunking

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Get.route", expected: 3) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Get.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Delete.route", expected: 3) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Delete.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.List.route", expected: 3) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.List.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Create.route", expected: 3) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Create.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.IpAccessControlLists.Get.route", expected: 3) {
                Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.IpAccessControlLists.Get.route)
            }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.IpAccessControlLists.Delete.route", expected: 3) {
                Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.IpAccessControlLists.Delete.route)
            }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.IpAccessControlLists.List.route", expected: 3) {
                Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.IpAccessControlLists.List.route)
            }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.IpAccessControlLists.Create.route", expected: 3) {
                Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.IpAccessControlLists.Create.route)
            }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Get.route", expected: 3) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Get.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Update.route", expected: 3) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Update.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Delete.route", expected: 3) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Delete.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.List.route", expected: 3) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.List.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Create.route", expected: 3) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Create.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.PhoneNumbers.Get.route", expected: 3) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.PhoneNumbers.Get.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.PhoneNumbers.Delete.route", expected: 3) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.PhoneNumbers.Delete.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.PhoneNumbers.List.route", expected: 3) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.PhoneNumbers.List.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.PhoneNumbers.Create.route", expected: 3) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.PhoneNumbers.Create.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.Recording.Get.route", expected: 3) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.Recording.Get.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.Recording.Update.route", expected: 3) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.Recording.Update.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.List.route", expected: 2) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.List.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.Create.route", expected: 2) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.Create.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.Get.route", expected: 2) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.Get.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.Update.route", expected: 2) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.Update.route) }
            Self.record("TwilioTrunkingContracts.API.V1.Trunks.Delete.route", expected: 2) { Benchmark.consume(TwilioTrunkingContracts.API.V1.Trunks.Delete.route) }
        }
    }
#endif
