#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Intelligence

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioIntelligenceContracts.API.V2.Operators.Custom.List.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Operators.Custom.List.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Operators.Custom.Create.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Operators.Custom.Create.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Operators.Custom.Get.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Operators.Custom.Get.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Operators.Custom.Update.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Operators.Custom.Update.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Operators.Custom.Delete.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Operators.Custom.Delete.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Operators.PreBuilt.Get.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Operators.PreBuilt.Get.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Operators.PreBuilt.List.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Operators.PreBuilt.List.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Operators.Get.route", expected: 3) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Operators.Get.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Operators.List.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Operators.List.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Encrypted.Get.route", expected: 3) {
                Benchmark.consume(TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Encrypted.Get.route)
            }
            Self.record("TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.List.route", expected: 3) {
                Benchmark.consume(TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.List.route)
            }
            Self.record("TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Get.route", expected: 4) {
                Benchmark.consume(TwilioIntelligenceContracts.API.V2.Transcripts.OperatorResults.Get.route)
            }
            Self.record("TwilioIntelligenceContracts.API.V2.Transcripts.Sentences.Encrypted.Get.route", expected: 3) {
                Benchmark.consume(TwilioIntelligenceContracts.API.V2.Transcripts.Sentences.Encrypted.Get.route)
            }
            Self.record("TwilioIntelligenceContracts.API.V2.Transcripts.Sentences.List.route", expected: 3) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Transcripts.Sentences.List.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Transcripts.Media.Get.route", expected: 3) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Transcripts.Media.Get.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Transcripts.List.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Transcripts.List.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Transcripts.Create.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Transcripts.Create.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Transcripts.Get.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Transcripts.Get.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Transcripts.Delete.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Transcripts.Delete.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Services.Operators.Create.route", expected: 3) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Services.Operators.Create.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Services.Operators.Delete.route", expected: 3) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Services.Operators.Delete.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Services.Operators.Get.route", expected: 3) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Services.Operators.Get.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Services.List.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Services.List.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Services.Create.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Services.Create.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Services.Get.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Services.Get.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Services.Update.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Services.Update.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.Services.Delete.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.Services.Delete.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.OperatorTypes.List.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.OperatorTypes.List.route) }
            Self.record("TwilioIntelligenceContracts.API.V2.OperatorTypes.Get.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V2.OperatorTypes.Get.route) }
            Self.record("TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.List.route", expected: 2) {
                Benchmark.consume(TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.List.route)
            }
            Self.record("TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Create.route", expected: 2) {
                Benchmark.consume(TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Create.route)
            }
            Self.record("TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Get.route", expected: 2) {
                Benchmark.consume(TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Get.route)
            }
            Self.record("TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Update.route", expected: 2) {
                Benchmark.consume(TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Update.route)
            }
            Self.record("TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Delete.route", expected: 2) {
                Benchmark.consume(TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Delete.route)
            }
            Self.record("TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.List.route", expected: 3) {
                Benchmark.consume(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.List.route)
            }
            Self.record("TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Get.route", expected: 3) {
                Benchmark.consume(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Versions.Get.route)
            }
            Self.record("TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.List.route", expected: 2) {
                Benchmark.consume(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.List.route)
            }
            Self.record("TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Create.route", expected: 2) {
                Benchmark.consume(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Create.route)
            }
            Self.record("TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Get.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Get.route) }
            Self.record("TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Update.route", expected: 2) {
                Benchmark.consume(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Update.route)
            }
            Self.record("TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Delete.route", expected: 2) {
                Benchmark.consume(TwilioIntelligenceContracts.API.V3.ControlPlane.Operators.Delete.route)
            }
            Self.record("TwilioIntelligenceContracts.API.V3.OperatorResults.List.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V3.OperatorResults.List.route) }
            Self.record("TwilioIntelligenceContracts.API.V3.OperatorResults.Get.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V3.OperatorResults.Get.route) }
            Self.record("TwilioIntelligenceContracts.API.V3.OperatorResults.Delete.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V3.OperatorResults.Delete.route) }
            Self.record("TwilioIntelligenceContracts.API.V3.Conversations.List.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V3.Conversations.List.route) }
            Self.record("TwilioIntelligenceContracts.API.V3.Conversations.Get.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V3.Conversations.Get.route) }
            Self.record("TwilioIntelligenceContracts.API.V3.RuleExecutions.Create.route", expected: 2) { Benchmark.consume(TwilioIntelligenceContracts.API.V3.RuleExecutions.Create.route) }
        }
    }
#endif
