#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Insights

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioInsightsContracts.API.V1.Voice.Settings.Get.route", expected: 2) { Benchmark.consume(TwilioInsightsContracts.API.V1.Voice.Settings.Get.route) }
            Self.record("TwilioInsightsContracts.API.V1.Voice.Settings.Update.route", expected: 2) { Benchmark.consume(TwilioInsightsContracts.API.V1.Voice.Settings.Update.route) }
            Self.record("TwilioInsightsContracts.API.V1.Voice.Annotation.Get.route", expected: 3) { Benchmark.consume(TwilioInsightsContracts.API.V1.Voice.Annotation.Get.route) }
            Self.record("TwilioInsightsContracts.API.V1.Voice.Annotation.Update.route", expected: 3) { Benchmark.consume(TwilioInsightsContracts.API.V1.Voice.Annotation.Update.route) }
            Self.record("TwilioInsightsContracts.API.V1.Voice.Summaries.List.route", expected: 2) { Benchmark.consume(TwilioInsightsContracts.API.V1.Voice.Summaries.List.route) }
            Self.record("TwilioInsightsContracts.API.V1.Voice.Events.List.route", expected: 3) { Benchmark.consume(TwilioInsightsContracts.API.V1.Voice.Events.List.route) }
            Self.record("TwilioInsightsContracts.API.V1.Voice.Metrics.List.route", expected: 3) { Benchmark.consume(TwilioInsightsContracts.API.V1.Voice.Metrics.List.route) }
            Self.record("TwilioInsightsContracts.API.V1.Voice.Summary.Get.route", expected: 3) { Benchmark.consume(TwilioInsightsContracts.API.V1.Voice.Summary.Get.route) }
            Self.record("TwilioInsightsContracts.API.V1.Voice.Get.route", expected: 3) { Benchmark.consume(TwilioInsightsContracts.API.V1.Voice.Get.route) }
            Self.record("TwilioInsightsContracts.API.V1.Conferences.Participants.Get.route", expected: 3) { Benchmark.consume(TwilioInsightsContracts.API.V1.Conferences.Participants.Get.route) }
            Self.record("TwilioInsightsContracts.API.V1.Conferences.Participants.List.route", expected: 3) { Benchmark.consume(TwilioInsightsContracts.API.V1.Conferences.Participants.List.route) }
            Self.record("TwilioInsightsContracts.API.V1.Conferences.Get.route", expected: 2) { Benchmark.consume(TwilioInsightsContracts.API.V1.Conferences.Get.route) }
            Self.record("TwilioInsightsContracts.API.V1.Conferences.List.route", expected: 2) { Benchmark.consume(TwilioInsightsContracts.API.V1.Conferences.List.route) }
            Self.record("TwilioInsightsContracts.API.V1.Video.Rooms.Participants.Get.route", expected: 3) { Benchmark.consume(TwilioInsightsContracts.API.V1.Video.Rooms.Participants.Get.route) }
            Self.record("TwilioInsightsContracts.API.V1.Video.Rooms.Participants.List.route", expected: 3) { Benchmark.consume(TwilioInsightsContracts.API.V1.Video.Rooms.Participants.List.route) }
            Self.record("TwilioInsightsContracts.API.V1.Video.Rooms.Get.route", expected: 2) { Benchmark.consume(TwilioInsightsContracts.API.V1.Video.Rooms.Get.route) }
            Self.record("TwilioInsightsContracts.API.V1.Video.Rooms.List.route", expected: 2) { Benchmark.consume(TwilioInsightsContracts.API.V1.Video.Rooms.List.route) }
            Self.record("TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Inbound.Create.route", expected: 2) {
                Benchmark.consume(TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Inbound.Create.route)
            }
            Self.record("TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Inbound.List.route", expected: 2) {
                Benchmark.consume(TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Inbound.List.route)
            }
            Self.record("TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Create.route", expected: 2) {
                Benchmark.consume(TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.Create.route)
            }
            Self.record("TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.List.route", expected: 2) {
                Benchmark.consume(TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound.List.route)
            }
            Self.record("TwilioInsightsContracts.API.V2.Voice.Reports.Create.route", expected: 2) { Benchmark.consume(TwilioInsightsContracts.API.V2.Voice.Reports.Create.route) }
            Self.record("TwilioInsightsContracts.API.V2.Voice.Reports.Get.route", expected: 2) { Benchmark.consume(TwilioInsightsContracts.API.V2.Voice.Reports.Get.route) }
            Self.record("TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Get.route", expected: 2) {
                Benchmark.consume(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Get.route)
            }
            Self.record("TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Create.route", expected: 2) {
                Benchmark.consume(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query.Create.route)
            }
            Self.record("TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Metadata.Get.route", expected: 2) {
                Benchmark.consume(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Metadata.Get.route)
            }
            Self.record("TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Results.Get.route", expected: 3) {
                Benchmark.consume(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Results.Get.route)
            }
            Self.record("TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.List.route", expected: 2) {
                Benchmark.consume(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.List.route)
            }
            Self.record("TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Create.route", expected: 2) {
                Benchmark.consume(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Create.route)
            }
            Self.record("TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Get.route", expected: 2) {
                Benchmark.consume(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Get.route)
            }
            Self.record("TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Delete.route", expected: 2) {
                Benchmark.consume(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Delete.route)
            }
            Self.record("TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.List.route", expected: 4) {
                Benchmark.consume(TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.List.route)
            }
            Self.record("TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Create.route", expected: 4) {
                Benchmark.consume(TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Create.route)
            }
            Self.record("TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Get.route", expected: 4) {
                Benchmark.consume(TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Get.route)
            }
            Self.record("TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Update.route", expected: 4) {
                Benchmark.consume(TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappings.Update.route)
            }
            Self.record("TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappingsCapacity.Get.route", expected: 4) {
                Benchmark.consume(TwilioInsightsContracts.API.V3.ControlPlane.ConversationInsights.CustomFieldMappingsCapacity.Get.route)
            }
        }
    }
#endif
