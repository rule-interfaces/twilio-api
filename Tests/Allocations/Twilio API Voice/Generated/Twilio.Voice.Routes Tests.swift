#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Voice

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioVoiceContracts.API.V1.Archives.Calls.Delete.route", expected: 3) { Benchmark.consume(TwilioVoiceContracts.API.V1.Archives.Calls.Delete.route) }
            Self.record("TwilioVoiceContracts.API.V1.ByocTrunks.List.route", expected: 2) { Benchmark.consume(TwilioVoiceContracts.API.V1.ByocTrunks.List.route) }
            Self.record("TwilioVoiceContracts.API.V1.ByocTrunks.Create.route", expected: 2) { Benchmark.consume(TwilioVoiceContracts.API.V1.ByocTrunks.Create.route) }
            Self.record("TwilioVoiceContracts.API.V1.ByocTrunks.Get.route", expected: 2) { Benchmark.consume(TwilioVoiceContracts.API.V1.ByocTrunks.Get.route) }
            Self.record("TwilioVoiceContracts.API.V1.ByocTrunks.Update.route", expected: 2) { Benchmark.consume(TwilioVoiceContracts.API.V1.ByocTrunks.Update.route) }
            Self.record("TwilioVoiceContracts.API.V1.ByocTrunks.Delete.route", expected: 2) { Benchmark.consume(TwilioVoiceContracts.API.V1.ByocTrunks.Delete.route) }
            Self.record("TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.List.route", expected: 4) { Benchmark.consume(TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.List.route) }
            Self.record("TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Create.route", expected: 4) { Benchmark.consume(TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Create.route) }
            Self.record("TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Get.route", expected: 4) { Benchmark.consume(TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Get.route) }
            Self.record("TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Update.route", expected: 4) { Benchmark.consume(TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Update.route) }
            Self.record("TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Delete.route", expected: 4) { Benchmark.consume(TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Delete.route) }
            Self.record("TwilioVoiceContracts.API.V1.ConnectionPolicies.List.route", expected: 3) { Benchmark.consume(TwilioVoiceContracts.API.V1.ConnectionPolicies.List.route) }
            Self.record("TwilioVoiceContracts.API.V1.ConnectionPolicies.Create.route", expected: 3) { Benchmark.consume(TwilioVoiceContracts.API.V1.ConnectionPolicies.Create.route) }
            Self.record("TwilioVoiceContracts.API.V1.ConnectionPolicies.Get.route", expected: 3) { Benchmark.consume(TwilioVoiceContracts.API.V1.ConnectionPolicies.Get.route) }
            Self.record("TwilioVoiceContracts.API.V1.ConnectionPolicies.Update.route", expected: 3) { Benchmark.consume(TwilioVoiceContracts.API.V1.ConnectionPolicies.Update.route) }
            Self.record("TwilioVoiceContracts.API.V1.ConnectionPolicies.Delete.route", expected: 3) { Benchmark.consume(TwilioVoiceContracts.API.V1.ConnectionPolicies.Delete.route) }
            Self.record("TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes.List.route", expected: 4) {
                Benchmark.consume(TwilioVoiceContracts.API.V1.DialingPermissions.Countries.HighRiskSpecialPrefixes.List.route)
            }
            Self.record("TwilioVoiceContracts.API.V1.DialingPermissions.Countries.Get.route", expected: 3) { Benchmark.consume(TwilioVoiceContracts.API.V1.DialingPermissions.Countries.Get.route) }
            Self.record("TwilioVoiceContracts.API.V1.DialingPermissions.Countries.List.route", expected: 3) { Benchmark.consume(TwilioVoiceContracts.API.V1.DialingPermissions.Countries.List.route) }
            Self.record("TwilioVoiceContracts.API.V1.DialingPermissions.BulkCountryUpdates.Create.route", expected: 4) {
                Benchmark.consume(TwilioVoiceContracts.API.V1.DialingPermissions.BulkCountryUpdates.Create.route)
            }
            Self.record("TwilioVoiceContracts.API.V1.Settings.Get.route", expected: 2) { Benchmark.consume(TwilioVoiceContracts.API.V1.Settings.Get.route) }
            Self.record("TwilioVoiceContracts.API.V1.Settings.Update.route", expected: 2) { Benchmark.consume(TwilioVoiceContracts.API.V1.Settings.Update.route) }
            Self.record("TwilioVoiceContracts.API.V1.IpRecords.List.route", expected: 2) { Benchmark.consume(TwilioVoiceContracts.API.V1.IpRecords.List.route) }
            Self.record("TwilioVoiceContracts.API.V1.IpRecords.Create.route", expected: 2) { Benchmark.consume(TwilioVoiceContracts.API.V1.IpRecords.Create.route) }
            Self.record("TwilioVoiceContracts.API.V1.IpRecords.Get.route", expected: 2) { Benchmark.consume(TwilioVoiceContracts.API.V1.IpRecords.Get.route) }
            Self.record("TwilioVoiceContracts.API.V1.IpRecords.Update.route", expected: 2) { Benchmark.consume(TwilioVoiceContracts.API.V1.IpRecords.Update.route) }
            Self.record("TwilioVoiceContracts.API.V1.IpRecords.Delete.route", expected: 2) { Benchmark.consume(TwilioVoiceContracts.API.V1.IpRecords.Delete.route) }
            Self.record("TwilioVoiceContracts.API.V1.SourceIpMappings.List.route", expected: 3) { Benchmark.consume(TwilioVoiceContracts.API.V1.SourceIpMappings.List.route) }
            Self.record("TwilioVoiceContracts.API.V1.SourceIpMappings.Create.route", expected: 3) { Benchmark.consume(TwilioVoiceContracts.API.V1.SourceIpMappings.Create.route) }
            Self.record("TwilioVoiceContracts.API.V1.SourceIpMappings.Get.route", expected: 3) { Benchmark.consume(TwilioVoiceContracts.API.V1.SourceIpMappings.Get.route) }
            Self.record("TwilioVoiceContracts.API.V1.SourceIpMappings.Update.route", expected: 3) { Benchmark.consume(TwilioVoiceContracts.API.V1.SourceIpMappings.Update.route) }
            Self.record("TwilioVoiceContracts.API.V1.SourceIpMappings.Delete.route", expected: 3) { Benchmark.consume(TwilioVoiceContracts.API.V1.SourceIpMappings.Delete.route) }
        }
    }
#endif
