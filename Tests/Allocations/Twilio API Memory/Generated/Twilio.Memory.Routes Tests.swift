#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Memory

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Lookup.Create.route", expected: 3) { Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Lookup.Create.route) }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.List.route", expected: 5) { Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.List.route) }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Create.route", expected: 4) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Create.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Get.route", expected: 4) { Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Get.route) }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Update.route", expected: 4) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Update.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Delete.route", expected: 4) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Identifiers.Delete.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.List.route", expected: 5) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.List.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.List.route", expected: 5) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.List.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Create.route", expected: 4) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Create.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Get.route", expected: 4) { Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Get.route) }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Update.route", expected: 4) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Update.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Delete.route", expected: 4) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Delete.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.List.route", expected: 5) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.List.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Create.route", expected: 4) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Create.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Get.route", expected: 4) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Get.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Update.route", expected: 4) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Update.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Delete.route", expected: 4) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Delete.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk.Update.route", expected: 3) { Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Bulk.Update.route) }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.List.route", expected: 5) { Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.List.route) }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.List.route", expected: 3) { Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.List.route) }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Create.route", expected: 3) { Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Create.route) }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Get.route", expected: 3) { Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Get.route) }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Get.route", expected: 4) { Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Get.route) }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Update.route", expected: 3) { Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Update.route) }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Delete.route", expected: 3) { Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Delete.route) }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Recall.route", expected: 4) { Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Recall.route) }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.List.route", expected: 3) { Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.List.route) }
            Self.record("TwilioMemoryContracts.API.V1.Stores.Profiles.Create.route", expected: 3) { Benchmark.consume(TwilioMemoryContracts.API.V1.Stores.Profiles.Create.route) }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Get.route", expected: 3) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Get.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Update.route", expected: 3) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Stores.IdentityResolutionSettings.Update.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.List.route", expected: 3) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.List.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Create.route", expected: 3) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Create.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Get.route", expected: 3) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Get.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Update.route", expected: 3) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Update.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Delete.route", expected: 3) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Stores.TraitGroups.Delete.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.List.route", expected: 3) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.List.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Create.route", expected: 3) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Create.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Get.route", expected: 3) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Get.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Update.route", expected: 3) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Update.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Delete.route", expected: 3) {
                Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Stores.DataMappings.Delete.route)
            }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Stores.List.route", expected: 2) { Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Stores.List.route) }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Stores.Create.route", expected: 2) { Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Create.route) }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Stores.Get.route", expected: 2) { Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Get.route) }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Stores.Update.route", expected: 2) { Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Update.route) }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Stores.Delete.route", expected: 2) { Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Stores.Delete.route) }
            Self.record("TwilioMemoryContracts.API.V1.ControlPlane.Operations.Get.route", expected: 2) { Benchmark.consume(TwilioMemoryContracts.API.V1.ControlPlane.Operations.Get.route) }
        }
    }
#endif
