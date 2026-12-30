#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Serverless

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioServerlessContracts.API.V1.Services.Assets.Versions.List.route", expected: 4) {
                Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Assets.Versions.List.route)
            }
            Self.record("TwilioServerlessContracts.API.V1.Services.Assets.Versions.Get.route", expected: 4) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Assets.Versions.Get.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Assets.List.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Assets.List.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Assets.Create.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Assets.Create.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Assets.Get.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Assets.Get.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Assets.Update.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Assets.Update.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Assets.Delete.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Assets.Delete.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Builds.Status.Get.route", expected: 4) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Builds.Status.Get.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Builds.StatusDetails.Get.route", expected: 4) {
                Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Builds.StatusDetails.Get.route)
            }
            Self.record("TwilioServerlessContracts.API.V1.Services.Builds.List.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Builds.List.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Builds.Create.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Builds.Create.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Builds.Get.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Builds.Get.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Builds.Delete.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Builds.Delete.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Environments.Deployments.List.route", expected: 4) {
                Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Environments.Deployments.List.route)
            }
            Self.record("TwilioServerlessContracts.API.V1.Services.Environments.Deployments.Create.route", expected: 4) {
                Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Environments.Deployments.Create.route)
            }
            Self.record("TwilioServerlessContracts.API.V1.Services.Environments.Deployments.Get.route", expected: 4) {
                Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Environments.Deployments.Get.route)
            }
            Self.record("TwilioServerlessContracts.API.V1.Services.Environments.Logs.List.route", expected: 4) {
                Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Environments.Logs.List.route)
            }
            Self.record("TwilioServerlessContracts.API.V1.Services.Environments.Logs.Get.route", expected: 4) {
                Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Environments.Logs.Get.route)
            }
            Self.record("TwilioServerlessContracts.API.V1.Services.Environments.Variables.List.route", expected: 4) {
                Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Environments.Variables.List.route)
            }
            Self.record("TwilioServerlessContracts.API.V1.Services.Environments.Variables.Create.route", expected: 4) {
                Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Environments.Variables.Create.route)
            }
            Self.record("TwilioServerlessContracts.API.V1.Services.Environments.Variables.Get.route", expected: 4) {
                Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Environments.Variables.Get.route)
            }
            Self.record("TwilioServerlessContracts.API.V1.Services.Environments.Variables.Update.route", expected: 4) {
                Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Environments.Variables.Update.route)
            }
            Self.record("TwilioServerlessContracts.API.V1.Services.Environments.Variables.Delete.route", expected: 4) {
                Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Environments.Variables.Delete.route)
            }
            Self.record("TwilioServerlessContracts.API.V1.Services.Environments.List.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Environments.List.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Environments.Create.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Environments.Create.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Environments.Get.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Environments.Get.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Environments.Delete.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Environments.Delete.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Functions.Versions.Content.Get.route", expected: 5) {
                Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Functions.Versions.Content.Get.route)
            }
            Self.record("TwilioServerlessContracts.API.V1.Services.Functions.Versions.List.route", expected: 4) {
                Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Functions.Versions.List.route)
            }
            Self.record("TwilioServerlessContracts.API.V1.Services.Functions.Versions.Get.route", expected: 4) {
                Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Functions.Versions.Get.route)
            }
            Self.record("TwilioServerlessContracts.API.V1.Services.Functions.List.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Functions.List.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Functions.Create.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Functions.Create.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Functions.Get.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Functions.Get.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Functions.Update.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Functions.Update.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Functions.Delete.route", expected: 3) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Functions.Delete.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.List.route", expected: 2) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.List.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Create.route", expected: 2) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Create.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Get.route", expected: 2) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Get.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Update.route", expected: 2) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Update.route) }
            Self.record("TwilioServerlessContracts.API.V1.Services.Delete.route", expected: 2) { Benchmark.consume(TwilioServerlessContracts.API.V1.Services.Delete.route) }
        }
    }
#endif
