#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Studio

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioStudioContracts.API.V1.Flows.Engagements.Context.Get.route", expected: 4) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Engagements.Context.Get.route) }
            Self.record("TwilioStudioContracts.API.V1.Flows.Engagements.Steps.Context.Get.route", expected: 5) {
                Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Engagements.Steps.Context.Get.route)
            }
            Self.record("TwilioStudioContracts.API.V1.Flows.Engagements.Steps.List.route", expected: 4) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Engagements.Steps.List.route) }
            Self.record("TwilioStudioContracts.API.V1.Flows.Engagements.Steps.Get.route", expected: 4) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Engagements.Steps.Get.route) }
            Self.record("TwilioStudioContracts.API.V1.Flows.Engagements.List.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Engagements.List.route) }
            Self.record("TwilioStudioContracts.API.V1.Flows.Engagements.Create.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Engagements.Create.route) }
            Self.record("TwilioStudioContracts.API.V1.Flows.Engagements.Get.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Engagements.Get.route) }
            Self.record("TwilioStudioContracts.API.V1.Flows.Engagements.Delete.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Engagements.Delete.route) }
            Self.record("TwilioStudioContracts.API.V1.Flows.Executions.Context.Get.route", expected: 4) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Executions.Context.Get.route) }
            Self.record("TwilioStudioContracts.API.V1.Flows.Executions.Steps.Context.Get.route", expected: 5) {
                Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Executions.Steps.Context.Get.route)
            }
            Self.record("TwilioStudioContracts.API.V1.Flows.Executions.Steps.List.route", expected: 4) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Executions.Steps.List.route) }
            Self.record("TwilioStudioContracts.API.V1.Flows.Executions.Steps.Get.route", expected: 4) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Executions.Steps.Get.route) }
            Self.record("TwilioStudioContracts.API.V1.Flows.Executions.List.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Executions.List.route) }
            Self.record("TwilioStudioContracts.API.V1.Flows.Executions.Create.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Executions.Create.route) }
            Self.record("TwilioStudioContracts.API.V1.Flows.Executions.Get.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Executions.Get.route) }
            Self.record("TwilioStudioContracts.API.V1.Flows.Executions.Update.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Executions.Update.route) }
            Self.record("TwilioStudioContracts.API.V1.Flows.Executions.Delete.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Executions.Delete.route) }
            Self.record("TwilioStudioContracts.API.V1.Flows.List.route", expected: 2) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.List.route) }
            Self.record("TwilioStudioContracts.API.V1.Flows.Get.route", expected: 2) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Get.route) }
            Self.record("TwilioStudioContracts.API.V1.Flows.Delete.route", expected: 2) { Benchmark.consume(TwilioStudioContracts.API.V1.Flows.Delete.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.Executions.Context.Get.route", expected: 4) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.Executions.Context.Get.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.Executions.Steps.Context.Get.route", expected: 5) {
                Benchmark.consume(TwilioStudioContracts.API.V2.Flows.Executions.Steps.Context.Get.route)
            }
            Self.record("TwilioStudioContracts.API.V2.Flows.Executions.Steps.List.route", expected: 4) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.Executions.Steps.List.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.Executions.Steps.Get.route", expected: 4) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.Executions.Steps.Get.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.Executions.List.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.Executions.List.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.Executions.Create.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.Executions.Create.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.Executions.Get.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.Executions.Get.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.Executions.Update.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.Executions.Update.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.Executions.Delete.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.Executions.Delete.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.Validate.Create.route", expected: 2) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.Validate.Create.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.Revisions.List.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.Revisions.List.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.Revisions.Get.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.Revisions.Get.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.TestUsers.Get.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.TestUsers.Get.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.TestUsers.Update.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.TestUsers.Update.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.List.route", expected: 2) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.List.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.Create.route", expected: 2) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.Create.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.Get.route", expected: 2) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.Get.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.Update.route", expected: 3) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.Update.route) }
            Self.record("TwilioStudioContracts.API.V2.Flows.Delete.route", expected: 2) { Benchmark.consume(TwilioStudioContracts.API.V2.Flows.Delete.route) }
        }
    }
#endif
