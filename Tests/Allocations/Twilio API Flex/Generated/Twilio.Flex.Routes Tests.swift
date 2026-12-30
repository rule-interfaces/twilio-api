#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Flex

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioFlexContracts.API.V1.Channels.List.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.Channels.List.route) }
            Self.record("TwilioFlexContracts.API.V1.Channels.Create.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.Channels.Create.route) }
            Self.record("TwilioFlexContracts.API.V1.Channels.Get.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.Channels.Get.route) }
            Self.record("TwilioFlexContracts.API.V1.Channels.Delete.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.Channels.Delete.route) }
            Self.record("TwilioFlexContracts.API.V1.Configuration.Get.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.Configuration.Get.route) }
            Self.record("TwilioFlexContracts.API.V1.Configuration.Update.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.Configuration.Update.route) }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.List.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.List.route)
            }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Get.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Get.route)
            }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Configurations.List.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Configurations.List.route) }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Configurations.Create.route", expected: 2) {
                Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Configurations.Create.route)
            }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Configurations.Get.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Configurations.Get.route) }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Configurations.Archive.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Configurations.Archive.route)
            }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.List.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.List.route)
            }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Create.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Create.route)
            }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Get.route", expected: 3) { Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Get.route) }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Archive.route", expected: 4) {
                Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Archive.route)
            }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Plugins.List.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Plugins.List.route) }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Plugins.Create.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Plugins.Create.route) }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Plugins.Get.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Plugins.Get.route) }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Plugins.Update.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Plugins.Update.route) }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Plugins.Archive.route", expected: 3) { Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Plugins.Archive.route) }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Releases.List.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Releases.List.route) }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Releases.Create.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Releases.Create.route) }
            Self.record("TwilioFlexContracts.API.V1.PluginService.Releases.Get.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.PluginService.Releases.Get.route) }
            Self.record("TwilioFlexContracts.API.V1.FlexFlows.List.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.FlexFlows.List.route) }
            Self.record("TwilioFlexContracts.API.V1.FlexFlows.Create.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.FlexFlows.Create.route) }
            Self.record("TwilioFlexContracts.API.V1.FlexFlows.Get.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.FlexFlows.Get.route) }
            Self.record("TwilioFlexContracts.API.V1.FlexFlows.Update.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.FlexFlows.Update.route) }
            Self.record("TwilioFlexContracts.API.V1.FlexFlows.Delete.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.FlexFlows.Delete.route) }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.List.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.List.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.Create.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.Create.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.List.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.List.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Create.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Create.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Update.route", expected: 4) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Update.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.List.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.List.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Create.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Create.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Get.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Get.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Update.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Update.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Delete.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Delete.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Categories.List.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Categories.List.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Categories.Create.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Categories.Create.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Categories.Update.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Categories.Update.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Categories.Delete.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Categories.Delete.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.List.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.List.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Create.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Create.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Update.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Update.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Delete.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Delete.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Settings.AnswerSets.Get.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Settings.AnswerSets.Get.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.QualityManagement.Settings.CommentTags.Get.route", expected: 3) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Insights.QualityManagement.Settings.CommentTags.Get.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Insights.Conversations.List.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.Insights.Conversations.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("TwilioFlexContracts.API.V1.Insights.Segments.List.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.Insights.Segments.List.route) }
            Self.record("TwilioFlexContracts.API.V1.Insights.Session.Create.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.Insights.Session.Create.route) }
            Self.record("TwilioFlexContracts.API.V1.Insights.UserRoles.Get.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.Insights.UserRoles.Get.route) }
            Self.record("TwilioFlexContracts.API.V1.Interactions.Channels.Invites.List.route", expected: 4) { Benchmark.consume(TwilioFlexContracts.API.V1.Interactions.Channels.Invites.List.route) }
            Self.record("TwilioFlexContracts.API.V1.Interactions.Channels.Invites.Create.route", expected: 4) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Interactions.Channels.Invites.Create.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Interactions.Channels.Participants.List.route", expected: 4) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Interactions.Channels.Participants.List.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Interactions.Channels.Participants.Create.route", expected: 4) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Interactions.Channels.Participants.Create.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Interactions.Channels.Participants.Update.route", expected: 4) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Interactions.Channels.Participants.Update.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Interactions.Channels.Transfers.Create.route", expected: 4) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Interactions.Channels.Transfers.Create.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Interactions.Channels.Transfers.Get.route", expected: 4) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Interactions.Channels.Transfers.Get.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Interactions.Channels.Transfers.Update.route", expected: 4) {
                Benchmark.consume(TwilioFlexContracts.API.V1.Interactions.Channels.Transfers.Update.route)
            }
            Self.record("TwilioFlexContracts.API.V1.Interactions.Channels.List.route", expected: 3) { Benchmark.consume(TwilioFlexContracts.API.V1.Interactions.Channels.List.route) }
            Self.record("TwilioFlexContracts.API.V1.Interactions.Channels.Get.route", expected: 3) { Benchmark.consume(TwilioFlexContracts.API.V1.Interactions.Channels.Get.route) }
            Self.record("TwilioFlexContracts.API.V1.Interactions.Channels.Update.route", expected: 3) { Benchmark.consume(TwilioFlexContracts.API.V1.Interactions.Channels.Update.route) }
            Self.record("TwilioFlexContracts.API.V1.Interactions.Create.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.Interactions.Create.route) }
            Self.record("TwilioFlexContracts.API.V1.Interactions.Get.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.Interactions.Get.route) }
            Self.record("TwilioFlexContracts.API.V1.Interactions.Update.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.Interactions.Update.route) }
            Self.record("TwilioFlexContracts.API.V1.Account.Provision.Status.Get.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.Account.Provision.Status.Get.route) }
            Self.record("TwilioFlexContracts.API.V1.WebChannels.List.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.WebChannels.List.route) }
            Self.record("TwilioFlexContracts.API.V1.WebChannels.Create.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.WebChannels.Create.route) }
            Self.record("TwilioFlexContracts.API.V1.WebChannels.Get.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.WebChannels.Get.route) }
            Self.record("TwilioFlexContracts.API.V1.WebChannels.Update.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.WebChannels.Update.route) }
            Self.record("TwilioFlexContracts.API.V1.WebChannels.Delete.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V1.WebChannels.Delete.route) }
            Self.record("TwilioFlexContracts.API.V2.Instances.Users.Get.route", expected: 3) { Benchmark.consume(TwilioFlexContracts.API.V2.Instances.Users.Get.route) }
            Self.record("TwilioFlexContracts.API.V2.Instances.Users.Update.route", expected: 3) { Benchmark.consume(TwilioFlexContracts.API.V2.Instances.Users.Update.route) }
            Self.record("TwilioFlexContracts.API.V2.WebChats.Create.route", expected: 2) { Benchmark.consume(TwilioFlexContracts.API.V2.WebChats.Create.route) }
        }
    }
#endif
