#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Knowledge

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioKnowledgeContracts.API.V1.Knowledge.Status.Get.route", expected: 3) { Benchmark.consume(TwilioKnowledgeContracts.API.V1.Knowledge.Status.Get.route) }
            Self.record("TwilioKnowledgeContracts.API.V1.Knowledge.Chunks.List.route", expected: 3) { Benchmark.consume(TwilioKnowledgeContracts.API.V1.Knowledge.Chunks.List.route) }
            Self.record("TwilioKnowledgeContracts.API.V1.Knowledge.List.route", expected: 2) { Benchmark.consume(TwilioKnowledgeContracts.API.V1.Knowledge.List.route) }
            Self.record("TwilioKnowledgeContracts.API.V1.Knowledge.Create.route", expected: 2) { Benchmark.consume(TwilioKnowledgeContracts.API.V1.Knowledge.Create.route) }
            Self.record("TwilioKnowledgeContracts.API.V1.Knowledge.Get.route", expected: 2) { Benchmark.consume(TwilioKnowledgeContracts.API.V1.Knowledge.Get.route) }
            Self.record("TwilioKnowledgeContracts.API.V1.Knowledge.Update.route", expected: 2) { Benchmark.consume(TwilioKnowledgeContracts.API.V1.Knowledge.Update.route) }
            Self.record("TwilioKnowledgeContracts.API.V1.Knowledge.Delete.route", expected: 2) { Benchmark.consume(TwilioKnowledgeContracts.API.V1.Knowledge.Delete.route) }
            Self.record("TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Chunks.List.route", expected: 4) {
                Benchmark.consume(TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Chunks.List.route)
            }
            Self.record("TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.List.route", expected: 3) { Benchmark.consume(TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.List.route) }
            Self.record("TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Create.route", expected: 3) {
                Benchmark.consume(TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Create.route)
            }
            Self.record("TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Get.route", expected: 3) { Benchmark.consume(TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Get.route) }
            Self.record("TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Update.route", expected: 3) {
                Benchmark.consume(TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Update.route)
            }
            Self.record("TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Delete.route", expected: 3) {
                Benchmark.consume(TwilioKnowledgeContracts.API.V2.KnowledgeBases.Knowledge.Delete.route)
            }
            Self.record("TwilioKnowledgeContracts.API.V2.KnowledgeBases.Search.route", expected: 3) { Benchmark.consume(TwilioKnowledgeContracts.API.V2.KnowledgeBases.Search.route) }
            Self.record("TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.List.route", expected: 2) {
                Benchmark.consume(TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.List.route)
            }
            Self.record("TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Create.route", expected: 2) {
                Benchmark.consume(TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Create.route)
            }
            Self.record("TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Get.route", expected: 2) {
                Benchmark.consume(TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Get.route)
            }
            Self.record("TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Update.route", expected: 2) {
                Benchmark.consume(TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Update.route)
            }
            Self.record("TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Delete.route", expected: 2) {
                Benchmark.consume(TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases.Delete.route)
            }
            Self.record("TwilioKnowledgeContracts.API.V2.ControlPlane.Operations.Get.route", expected: 2) { Benchmark.consume(TwilioKnowledgeContracts.API.V2.ControlPlane.Operations.Get.route) }
        }
    }
#endif
