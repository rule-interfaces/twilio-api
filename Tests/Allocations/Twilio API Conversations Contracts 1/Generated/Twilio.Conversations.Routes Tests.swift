#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Conversations_Contracts_1

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioConversationsContracts1.V1.Configuration.Addresses.List.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Configuration.Addresses.List.route) }
            Self.record("TwilioConversationsContracts1.V1.Configuration.Addresses.Create.route", expected: 2) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Configuration.Addresses.Create.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Configuration.Addresses.Get.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Configuration.Addresses.Get.route) }
            Self.record("TwilioConversationsContracts1.V1.Configuration.Addresses.Update.route", expected: 2) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Configuration.Addresses.Update.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Configuration.Addresses.Delete.route", expected: 2) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Configuration.Addresses.Delete.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Configuration.Webhooks.Get.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Configuration.Webhooks.Get.route) }
            Self.record("TwilioConversationsContracts1.V1.Configuration.Webhooks.Update.route", expected: 2) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Configuration.Webhooks.Update.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Configuration.Get.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Configuration.Get.route) }
            Self.record("TwilioConversationsContracts1.V1.Configuration.Update.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Configuration.Update.route) }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Messages.Receipts.Get.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Messages.Receipts.Get.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Messages.Receipts.List.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Messages.Receipts.List.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Messages.List.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Messages.List.route) }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Messages.Create.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Messages.Create.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Messages.Get.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Messages.Get.route) }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Messages.Update.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Messages.Update.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Messages.Delete.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Messages.Delete.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Participants.List.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Participants.List.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Participants.Create.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Participants.Create.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Participants.Get.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Participants.Get.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Participants.Update.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Participants.Update.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Participants.Delete.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Participants.Delete.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Webhooks.List.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Webhooks.List.route) }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Webhooks.Create.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Webhooks.Create.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Webhooks.Get.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Webhooks.Get.route) }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Webhooks.Update.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Webhooks.Update.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Webhooks.Delete.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Webhooks.Delete.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Conversations.List.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.List.route) }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Create.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Create.route) }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Get.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Get.route) }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Update.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Update.route) }
            Self.record("TwilioConversationsContracts1.V1.Conversations.Delete.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Conversations.Delete.route) }
            Self.record("TwilioConversationsContracts1.V1.ConversationWithParticipants.Create.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.ConversationWithParticipants.Create.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Credentials.List.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Credentials.List.route) }
            Self.record("TwilioConversationsContracts1.V1.Credentials.Create.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Credentials.Create.route) }
            Self.record("TwilioConversationsContracts1.V1.Credentials.Get.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Credentials.Get.route) }
            Self.record("TwilioConversationsContracts1.V1.Credentials.Update.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Credentials.Update.route) }
            Self.record("TwilioConversationsContracts1.V1.Credentials.Delete.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Credentials.Delete.route) }
            Self.record("TwilioConversationsContracts1.V1.ParticipantConversations.List.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.ParticipantConversations.List.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Roles.List.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Roles.List.route) }
            Self.record("TwilioConversationsContracts1.V1.Roles.Create.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Roles.Create.route) }
            Self.record("TwilioConversationsContracts1.V1.Roles.Get.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Roles.Get.route) }
            Self.record("TwilioConversationsContracts1.V1.Roles.Update.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Roles.Update.route) }
            Self.record("TwilioConversationsContracts1.V1.Roles.Delete.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Roles.Delete.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Bindings.Get.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Bindings.Get.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Bindings.Delete.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Bindings.Delete.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Bindings.List.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Bindings.List.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Configuration.Notifications.Get.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Configuration.Notifications.Get.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Configuration.Notifications.Update.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Configuration.Notifications.Update.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Configuration.Webhooks.Get.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Configuration.Webhooks.Get.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Configuration.Webhooks.Update.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Configuration.Webhooks.Update.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("TwilioConversationsContracts1.V1.Services.Configuration.Get.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Configuration.Get.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Configuration.Update.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Configuration.Update.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts.Get.route", expected: 5) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts.Get.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts.List.route", expected: 5) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Messages.Receipts.List.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Messages.List.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Messages.List.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Messages.Create.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Messages.Create.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Messages.Get.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Messages.Get.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Messages.Update.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Messages.Update.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Messages.Delete.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Messages.Delete.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Participants.List.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Participants.List.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Participants.Create.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Participants.Create.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Participants.Get.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Participants.Get.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Participants.Update.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Participants.Update.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Participants.Delete.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Participants.Delete.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.List.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.List.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Create.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Create.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Get.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Get.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Update.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Update.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Delete.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Delete.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.List.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.List.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Create.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Create.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Get.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Get.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Update.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Update.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Conversations.Delete.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Conversations.Delete.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.ParticipantConversations.List.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.ParticipantConversations.List.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Roles.List.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Roles.List.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Roles.Create.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Roles.Create.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Roles.Get.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Roles.Get.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Roles.Update.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Roles.Update.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Roles.Delete.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Roles.Delete.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Users.Conversations.Get.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Users.Conversations.Get.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Users.Conversations.Update.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Users.Conversations.Update.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Users.Conversations.Delete.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Users.Conversations.Delete.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Users.Conversations.List.route", expected: 4) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.Users.Conversations.List.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Users.List.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Users.List.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Users.Create.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Users.Create.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Users.Get.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Users.Get.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Users.Update.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Users.Update.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Users.Delete.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Users.Delete.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.List.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.List.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Create.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Create.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.CreateConversationWithParticipant.route", expected: 3) {
                Benchmark.consume(TwilioConversationsContracts1.V1.Services.CreateConversationWithParticipant.route)
            }
            Self.record("TwilioConversationsContracts1.V1.Services.Get.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Get.route) }
            Self.record("TwilioConversationsContracts1.V1.Services.Delete.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Services.Delete.route) }
            Self.record("TwilioConversationsContracts1.V1.Users.Conversations.Get.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Users.Conversations.Get.route) }
            Self.record("TwilioConversationsContracts1.V1.Users.Conversations.Update.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Users.Conversations.Update.route) }
            Self.record("TwilioConversationsContracts1.V1.Users.Conversations.Delete.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Users.Conversations.Delete.route) }
            Self.record("TwilioConversationsContracts1.V1.Users.Conversations.List.route", expected: 3) { Benchmark.consume(TwilioConversationsContracts1.V1.Users.Conversations.List.route) }
            Self.record("TwilioConversationsContracts1.V1.Users.List.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Users.List.route) }
            Self.record("TwilioConversationsContracts1.V1.Users.Create.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Users.Create.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("TwilioConversationsContracts1.V1.Users.Get.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Users.Get.route) }
            Self.record("TwilioConversationsContracts1.V1.Users.Update.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Users.Update.route) }
            Self.record("TwilioConversationsContracts1.V1.Users.Delete.route", expected: 2) { Benchmark.consume(TwilioConversationsContracts1.V1.Users.Delete.route) }
        }
    }
#endif
