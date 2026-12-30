#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Contracts_2

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioContracts2.Accounts.Messages.Media.Get.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.Messages.Media.Get.route) }
            Self.record("TwilioContracts2.Accounts.Messages.Media.Delete.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.Messages.Media.Delete.route) }
            Self.record("TwilioContracts2.Accounts.Messages.Media.List.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.Messages.Media.List.route) }
            Self.record("TwilioContracts2.Accounts.Messages.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Messages.List.route) }
            Self.record("TwilioContracts2.Accounts.Messages.Create.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Messages.Create.route) }
            Self.record("TwilioContracts2.Accounts.Messages.Feedback.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.Messages.Feedback.route) }
            Self.record("TwilioContracts2.Accounts.Messages.Get.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Messages.Get.route) }
            Self.record("TwilioContracts2.Accounts.Messages.Update.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Messages.Update.route) }
            Self.record("TwilioContracts2.Accounts.Messages.Delete.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Messages.Delete.route) }
            Self.record("TwilioContracts2.Accounts.Queues.Members.Get.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.Queues.Members.Get.route) }
            Self.record("TwilioContracts2.Accounts.Queues.Members.Update.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.Queues.Members.Update.route) }
            Self.record("TwilioContracts2.Accounts.Queues.Members.List.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.Queues.Members.List.route) }
            Self.record("TwilioContracts2.Accounts.Queues.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Queues.List.route) }
            Self.record("TwilioContracts2.Accounts.Queues.Create.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Queues.Create.route) }
            Self.record("TwilioContracts2.Accounts.Queues.Get.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Queues.Get.route) }
            Self.record("TwilioContracts2.Accounts.Queues.Update.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Queues.Update.route) }
            Self.record("TwilioContracts2.Accounts.Queues.Delete.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Queues.Delete.route) }
            Self.record("TwilioContracts2.Accounts.SigningKeys.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.SigningKeys.List.route) }
            Self.record("TwilioContracts2.Accounts.SigningKeys.Create.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.SigningKeys.Create.route) }
            Self.record("TwilioContracts2.Accounts.SigningKeys.Get.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.SigningKeys.Get.route) }
            Self.record("TwilioContracts2.Accounts.SigningKeys.Update.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.SigningKeys.Update.route) }
            Self.record("TwilioContracts2.Accounts.SigningKeys.Delete.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.SigningKeys.Delete.route) }
            Self.record("TwilioContracts2.Accounts.Notifications.Get.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Notifications.Get.route) }
            Self.record("TwilioContracts2.Accounts.Notifications.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Notifications.List.route) }
            Self.record("TwilioContracts2.Accounts.OutgoingCallerIds.Get.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.OutgoingCallerIds.Get.route) }
            Self.record("TwilioContracts2.Accounts.OutgoingCallerIds.Update.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.OutgoingCallerIds.Update.route) }
            Self.record("TwilioContracts2.Accounts.OutgoingCallerIds.Delete.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.OutgoingCallerIds.Delete.route) }
            Self.record("TwilioContracts2.Accounts.OutgoingCallerIds.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.OutgoingCallerIds.List.route) }
            Self.record("TwilioContracts2.Accounts.OutgoingCallerIds.Create.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.OutgoingCallerIds.Create.route) }
            Self.record("TwilioContracts2.Accounts.Recordings.Transcriptions.Get.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.Recordings.Transcriptions.Get.route) }
            Self.record("TwilioContracts2.Accounts.Recordings.Transcriptions.Delete.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.Recordings.Transcriptions.Delete.route) }
            Self.record("TwilioContracts2.Accounts.Recordings.Transcriptions.List.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.Recordings.Transcriptions.List.route) }
            Self.record("TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Data.Get.route", expected: 6) {
                Benchmark.consume(TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Data.Get.route)
            }
            Self.record("TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Get.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Get.route)
            }
            Self.record("TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Delete.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Delete.route)
            }
            Self.record("TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.List.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.List.route)
            }
            Self.record("TwilioContracts2.Accounts.Recordings.AddOnResults.Get.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.Recordings.AddOnResults.Get.route) }
            Self.record("TwilioContracts2.Accounts.Recordings.AddOnResults.Delete.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.Recordings.AddOnResults.Delete.route) }
            Self.record("TwilioContracts2.Accounts.Recordings.AddOnResults.List.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.Recordings.AddOnResults.List.route) }
            Self.record("TwilioContracts2.Accounts.Recordings.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Recordings.List.route) }
            Self.record("TwilioContracts2.Accounts.Recordings.Get.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Recordings.Get.route) }
            Self.record("TwilioContracts2.Accounts.Recordings.Delete.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Recordings.Delete.route) }
            Self.record("TwilioContracts2.Accounts.SMS.ShortCodes.Get.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.SMS.ShortCodes.Get.route) }
            Self.record("TwilioContracts2.Accounts.SMS.ShortCodes.Update.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.SMS.ShortCodes.Update.route) }
            Self.record("TwilioContracts2.Accounts.SMS.ShortCodes.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.SMS.ShortCodes.List.route) }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.CredentialListMappings.List.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.CredentialListMappings.List.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.CredentialListMappings.Create.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.CredentialListMappings.Create.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.CredentialListMappings.Get.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.CredentialListMappings.Get.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.CredentialListMappings.Delete.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.CredentialListMappings.Delete.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.IpAccessControlListMappings.List.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.IpAccessControlListMappings.List.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.IpAccessControlListMappings.Create.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.IpAccessControlListMappings.Create.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.IpAccessControlListMappings.Get.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.IpAccessControlListMappings.Get.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.IpAccessControlListMappings.Delete.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.IpAccessControlListMappings.Delete.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.List.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.List.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.Create.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.Create.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.Get.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.Get.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.Delete.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.Delete.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.CredentialListMappings.List.route", expected: 4) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.CredentialListMappings.List.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.CredentialListMappings.Create.route", expected: 4) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.CredentialListMappings.Create.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.CredentialListMappings.Get.route", expected: 4) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.CredentialListMappings.Get.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.CredentialListMappings.Delete.route", expected: 4) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.CredentialListMappings.Delete.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.IpAccessControlListMappings.Get.route", expected: 4) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.IpAccessControlListMappings.Get.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.IpAccessControlListMappings.Delete.route", expected: 4) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.IpAccessControlListMappings.Delete.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.IpAccessControlListMappings.List.route", expected: 4) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.IpAccessControlListMappings.List.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.IpAccessControlListMappings.Create.route", expected: 4) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.IpAccessControlListMappings.Create.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.List.route) }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.Create.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.Create.route) }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.Get.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.Get.route) }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.Update.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.Update.route) }
            Self.record("TwilioContracts2.Accounts.SIP.Domains.Delete.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.SIP.Domains.Delete.route) }
            Self.record("TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.List.route", expected: 4) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.List.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Create.route", expected: 4) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Create.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Get.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Get.route) }
            Self.record("TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Update.route", expected: 4) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Update.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Delete.route", expected: 4) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Delete.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.CredentialLists.List.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.SIP.CredentialLists.List.route) }
            Self.record("TwilioContracts2.Accounts.SIP.CredentialLists.Create.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.SIP.CredentialLists.Create.route) }
            Self.record("TwilioContracts2.Accounts.SIP.CredentialLists.Get.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.SIP.CredentialLists.Get.route) }
            Self.record("TwilioContracts2.Accounts.SIP.CredentialLists.Update.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.SIP.CredentialLists.Update.route) }
            Self.record("TwilioContracts2.Accounts.SIP.CredentialLists.Delete.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.SIP.CredentialLists.Delete.route) }
            Self.record("TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.List.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.List.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Create.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Create.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Get.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Get.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Update.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Update.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Delete.route", expected: 5) {
                Benchmark.consume(TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Delete.route)
            }
            Self.record("TwilioContracts2.Accounts.SIP.IpAccessControlLists.List.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.SIP.IpAccessControlLists.List.route) }
            Self.record("TwilioContracts2.Accounts.SIP.IpAccessControlLists.Create.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.SIP.IpAccessControlLists.Create.route) }
            Self.record("TwilioContracts2.Accounts.SIP.IpAccessControlLists.Get.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.SIP.IpAccessControlLists.Get.route) }
            Self.record("TwilioContracts2.Accounts.SIP.IpAccessControlLists.Update.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.SIP.IpAccessControlLists.Update.route) }
            Self.record("TwilioContracts2.Accounts.SIP.IpAccessControlLists.Delete.route", expected: 4) { Benchmark.consume(TwilioContracts2.Accounts.SIP.IpAccessControlLists.Delete.route) }
            Self.record("TwilioContracts2.Accounts.Transcriptions.Get.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Transcriptions.Get.route) }
            Self.record("TwilioContracts2.Accounts.Transcriptions.Delete.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Transcriptions.Delete.route) }
            Self.record("TwilioContracts2.Accounts.Transcriptions.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Transcriptions.List.route) }
            Self.record("TwilioContracts2.Accounts.Usage.Records.AllTime.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Usage.Records.AllTime.List.route) }
            Self.record("TwilioContracts2.Accounts.Usage.Records.Daily.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Usage.Records.Daily.List.route) }
            Self.record("TwilioContracts2.Accounts.Usage.Records.LastMonth.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Usage.Records.LastMonth.List.route) }
            Self.record("TwilioContracts2.Accounts.Usage.Records.Monthly.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Usage.Records.Monthly.List.route) }
            Self.record("TwilioContracts2.Accounts.Usage.Records.ThisMonth.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Usage.Records.ThisMonth.List.route) }
            Self.record("TwilioContracts2.Accounts.Usage.Records.Today.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Usage.Records.Today.List.route) }
            Self.record("TwilioContracts2.Accounts.Usage.Records.Yearly.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Usage.Records.Yearly.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("TwilioContracts2.Accounts.Usage.Records.Yesterday.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Usage.Records.Yesterday.List.route) }
            Self.record("TwilioContracts2.Accounts.Usage.Records.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Usage.Records.List.route) }
            Self.record("TwilioContracts2.Accounts.Usage.Triggers.Get.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Usage.Triggers.Get.route) }
            Self.record("TwilioContracts2.Accounts.Usage.Triggers.Update.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Usage.Triggers.Update.route) }
            Self.record("TwilioContracts2.Accounts.Usage.Triggers.Delete.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Usage.Triggers.Delete.route) }
            Self.record("TwilioContracts2.Accounts.Usage.Triggers.List.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Usage.Triggers.List.route) }
            Self.record("TwilioContracts2.Accounts.Usage.Triggers.Create.route", expected: 3) { Benchmark.consume(TwilioContracts2.Accounts.Usage.Triggers.Create.route) }
        }
    }
#endif
