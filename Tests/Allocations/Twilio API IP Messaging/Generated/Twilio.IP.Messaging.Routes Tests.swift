#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_IP_Messaging

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Get.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Get.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Delete.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Delete.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.List.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.List.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Create.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Invites.Create.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Members.Get.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Members.Get.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Members.Update.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Members.Update.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Members.Delete.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Members.Delete.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Members.List.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Members.List.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Members.Create.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Members.Create.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Get.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Get.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Update.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Update.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Delete.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Delete.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.List.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.List.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Create.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Create.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.List.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.List.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Create.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Create.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Get.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Get.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Update.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Update.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Channels.Delete.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Channels.Delete.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Roles.Get.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Roles.Get.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Roles.Update.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Roles.Update.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Roles.Delete.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Roles.Delete.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Roles.List.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Roles.List.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Roles.Create.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Roles.Create.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Users.Channels.List.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Users.Channels.List.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Users.List.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Users.List.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Users.Create.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Users.Create.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Users.Get.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Users.Get.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Users.Update.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Users.Update.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Users.Delete.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Users.Delete.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.List.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.List.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Create.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Create.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Get.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Get.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Update.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Update.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Services.Delete.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Services.Delete.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Credentials.List.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Credentials.List.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Credentials.Create.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Credentials.Create.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Credentials.Get.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Credentials.Get.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Credentials.Update.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Credentials.Update.route) }
            Self.record("TwilioIPMessagingContracts.API.V1.Credentials.Delete.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V1.Credentials.Delete.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Bindings.List.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Bindings.List.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Bindings.Get.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Bindings.Get.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Bindings.Delete.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Bindings.Delete.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.List.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.List.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Create.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Create.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Get.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Get.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Update.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Update.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Delete.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Delete.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Invites.Get.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Invites.Get.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Invites.Delete.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Invites.Delete.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Invites.List.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Invites.List.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Invites.Create.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Invites.Create.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Get.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Get.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Update.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Update.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Delete.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Delete.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Members.List.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Members.List.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Create.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Create.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Get.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Get.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Update.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Update.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Delete.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Delete.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.List.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.List.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Create.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Create.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.List.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.List.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Create.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Create.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Get.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Get.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Update.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Update.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Channels.Delete.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Channels.Delete.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Roles.Get.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Roles.Get.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Roles.Update.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Roles.Update.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Roles.Delete.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Roles.Delete.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Roles.List.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Roles.List.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Roles.Create.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Roles.Create.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Users.Bindings.List.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Users.Bindings.List.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Users.Bindings.Get.route", expected: 4) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Users.Bindings.Get.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Users.Bindings.Delete.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Users.Bindings.Delete.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Users.Channels.List.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Users.Channels.List.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Get.route", expected: 4) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Get.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Update.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Update.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Delete.route", expected: 4) {
                Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Delete.route)
            }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Users.List.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Users.List.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Users.Create.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Users.Create.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Users.Get.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Users.Get.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Users.Update.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Users.Update.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Users.Delete.route", expected: 3) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Users.Delete.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.List.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.List.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Create.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Create.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Get.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Get.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Update.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Update.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Services.Delete.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Services.Delete.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Credentials.List.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Credentials.List.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Credentials.Create.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Credentials.Create.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Credentials.Get.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Credentials.Get.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Credentials.Update.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Credentials.Update.route) }
            Self.record("TwilioIPMessagingContracts.API.V2.Credentials.Delete.route", expected: 2) { Benchmark.consume(TwilioIPMessagingContracts.API.V2.Credentials.Delete.route) }
        }
    }
#endif
