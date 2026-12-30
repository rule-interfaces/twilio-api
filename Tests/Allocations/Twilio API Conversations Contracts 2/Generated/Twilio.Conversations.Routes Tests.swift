#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Conversations_Contracts_2

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioConversationsContracts2.V2.ControlPlane.Configurations.List.route", expected: 2) {
                Benchmark.consume(TwilioConversationsContracts2.V2.ControlPlane.Configurations.List.route)
            }
            Self.record("TwilioConversationsContracts2.V2.ControlPlane.Configurations.Create.route", expected: 2) {
                Benchmark.consume(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Create.route)
            }
            Self.record("TwilioConversationsContracts2.V2.ControlPlane.Configurations.Get.route", expected: 2) {
                Benchmark.consume(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Get.route)
            }
            Self.record("TwilioConversationsContracts2.V2.ControlPlane.Configurations.Update.route", expected: 2) {
                Benchmark.consume(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Update.route)
            }
            Self.record("TwilioConversationsContracts2.V2.ControlPlane.Configurations.Patch.route", expected: 2) {
                Benchmark.consume(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Patch.route)
            }
            Self.record("TwilioConversationsContracts2.V2.ControlPlane.Configurations.Delete.route", expected: 2) {
                Benchmark.consume(TwilioConversationsContracts2.V2.ControlPlane.Configurations.Delete.route)
            }
            Self.record("TwilioConversationsContracts2.V2.ControlPlane.Operations.Get.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts2.V2.ControlPlane.Operations.Get.route) }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Actions.Create.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Actions.Create.route) }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Actions.Get.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Actions.Get.route) }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Participants.List.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Participants.List.route)
            }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Participants.Create.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Participants.Create.route)
            }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Participants.Get.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Participants.Get.route)
            }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Participants.Update.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Participants.Update.route)
            }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Communications.List.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Communications.List.route)
            }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Communications.Create.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Communications.Create.route)
            }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Communications.Get.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Communications.Get.route)
            }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Contexts.List.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Contexts.List.route) }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Contexts.Create.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Contexts.Create.route)
            }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Contexts.Get.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Contexts.Get.route) }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Contexts.Delete.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Contexts.Delete.route)
            }
            Self.record("TwilioConversationsContracts2.V2.Conversations.List.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.List.route) }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Create.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Create.route) }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Get.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Get.route) }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Update.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Update.route) }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Patch.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Patch.route) }
            Self.record("TwilioConversationsContracts2.V2.Conversations.Delete.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts2.V2.Conversations.Delete.route) }
        }
    }
#endif
