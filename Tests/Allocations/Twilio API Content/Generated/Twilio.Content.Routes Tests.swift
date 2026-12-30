#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Content

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp.Create.route", expected: 4) {
                Benchmark.consume(TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp.Create.route)
            }
            Self.record("TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp.Update.route", expected: 4) {
                Benchmark.consume(TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp.Update.route)
            }
            Self.record("TwilioContentContracts.API.V1.Content.ApprovalRequests.Get.route", expected: 3) { Benchmark.consume(TwilioContentContracts.API.V1.Content.ApprovalRequests.Get.route) }
            Self.record("TwilioContentContracts.API.V1.Content.List.route", expected: 2) { Benchmark.consume(TwilioContentContracts.API.V1.Content.List.route) }
            Self.record("TwilioContentContracts.API.V1.Content.Create.route", expected: 2) { Benchmark.consume(TwilioContentContracts.API.V1.Content.Create.route) }
            Self.record("TwilioContentContracts.API.V1.Content.Get.route", expected: 2) { Benchmark.consume(TwilioContentContracts.API.V1.Content.Get.route) }
            Self.record("TwilioContentContracts.API.V1.Content.Update.route", expected: 2) { Benchmark.consume(TwilioContentContracts.API.V1.Content.Update.route) }
            Self.record("TwilioContentContracts.API.V1.Content.Delete.route", expected: 2) { Benchmark.consume(TwilioContentContracts.API.V1.Content.Delete.route) }
            Self.record("TwilioContentContracts.API.V1.ContentAndApprovals.List.route", expected: 3) { Benchmark.consume(TwilioContentContracts.API.V1.ContentAndApprovals.List.route) }
            Self.record("TwilioContentContracts.API.V1.LegacyContent.List.route", expected: 2) { Benchmark.consume(TwilioContentContracts.API.V1.LegacyContent.List.route) }
            Self.record("TwilioContentContracts.API.V2.Content.List.route", expected: 2) { Benchmark.consume(TwilioContentContracts.API.V2.Content.List.route) }
            Self.record("TwilioContentContracts.API.V2.ContentAndApprovals.List.route", expected: 3) { Benchmark.consume(TwilioContentContracts.API.V2.ContentAndApprovals.List.route) }
        }
    }
#endif
