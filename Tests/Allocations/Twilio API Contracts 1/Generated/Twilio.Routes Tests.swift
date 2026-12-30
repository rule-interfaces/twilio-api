#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Contracts_1

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioContracts1.Accounts.Addresses.DependentPhoneNumbers.List.route", expected: 4) {
                Benchmark.consume(TwilioContracts1.Accounts.Addresses.DependentPhoneNumbers.List.route)
            }
            Self.record("TwilioContracts1.Accounts.Addresses.List.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Addresses.List.route) }
            Self.record("TwilioContracts1.Accounts.Addresses.Create.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Addresses.Create.route) }
            Self.record("TwilioContracts1.Accounts.Addresses.Get.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Addresses.Get.route) }
            Self.record("TwilioContracts1.Accounts.Addresses.Update.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Addresses.Update.route) }
            Self.record("TwilioContracts1.Accounts.Addresses.Delete.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Addresses.Delete.route) }
            Self.record("TwilioContracts1.Accounts.Applications.List.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Applications.List.route) }
            Self.record("TwilioContracts1.Accounts.Applications.Create.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Applications.Create.route) }
            Self.record("TwilioContracts1.Accounts.Applications.Get.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Applications.Get.route) }
            Self.record("TwilioContracts1.Accounts.Applications.Update.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Applications.Update.route) }
            Self.record("TwilioContracts1.Accounts.Applications.Delete.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Applications.Delete.route) }
            Self.record("TwilioContracts1.Accounts.AuthorizedConnectApps.Get.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.AuthorizedConnectApps.Get.route) }
            Self.record("TwilioContracts1.Accounts.AuthorizedConnectApps.List.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.AuthorizedConnectApps.List.route) }
            Self.record("TwilioContracts1.Accounts.AvailablePhoneNumbers.Local.List.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.AvailablePhoneNumbers.Local.List.route) }
            Self.record("TwilioContracts1.Accounts.AvailablePhoneNumbers.MachineToMachine.List.route", expected: 4) {
                Benchmark.consume(TwilioContracts1.Accounts.AvailablePhoneNumbers.MachineToMachine.List.route)
            }
            Self.record("TwilioContracts1.Accounts.AvailablePhoneNumbers.Mobile.List.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.AvailablePhoneNumbers.Mobile.List.route) }
            Self.record("TwilioContracts1.Accounts.AvailablePhoneNumbers.National.List.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.AvailablePhoneNumbers.National.List.route) }
            Self.record("TwilioContracts1.Accounts.AvailablePhoneNumbers.SharedCost.List.route", expected: 4) {
                Benchmark.consume(TwilioContracts1.Accounts.AvailablePhoneNumbers.SharedCost.List.route)
            }
            Self.record("TwilioContracts1.Accounts.AvailablePhoneNumbers.TollFree.List.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.AvailablePhoneNumbers.TollFree.List.route) }
            Self.record("TwilioContracts1.Accounts.AvailablePhoneNumbers.Voip.List.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.AvailablePhoneNumbers.Voip.List.route) }
            Self.record("TwilioContracts1.Accounts.AvailablePhoneNumbers.List.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.AvailablePhoneNumbers.List.route) }
            Self.record("TwilioContracts1.Accounts.AvailablePhoneNumbers.Get.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.AvailablePhoneNumbers.Get.route) }
            Self.record("TwilioContracts1.Accounts.Balance.Get.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Balance.Get.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Events.List.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Events.List.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Notifications.Get.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Notifications.Get.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Notifications.List.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Notifications.List.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Recordings.List.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Recordings.List.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Recordings.Create.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Recordings.Create.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Recordings.Get.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Recordings.Get.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Recordings.Update.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Recordings.Update.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Recordings.Delete.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Recordings.Delete.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Payments.Create.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Payments.Create.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Payments.Update.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Payments.Update.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Transcriptions.Create.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Transcriptions.Create.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Transcriptions.Update.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Transcriptions.Update.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Siprec.Create.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Siprec.Create.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Siprec.Update.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Siprec.Update.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Streams.Create.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Streams.Create.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Streams.Update.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Streams.Update.route) }
            Self.record("TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions.Create.route", expected: 4) {
                Benchmark.consume(TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions.Create.route)
            }
            Self.record("TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions.Delete.route", expected: 4) {
                Benchmark.consume(TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions.Delete.route)
            }
            Self.record("TwilioContracts1.Accounts.Calls.List.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Calls.List.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Create.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Create.route) }
            Self.record("TwilioContracts1.Accounts.Calls.CreateUserDefinedMessage.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Calls.CreateUserDefinedMessage.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Get.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Get.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Update.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Update.route) }
            Self.record("TwilioContracts1.Accounts.Calls.Delete.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Calls.Delete.route) }
            Self.record("TwilioContracts1.Accounts.Conferences.Recordings.List.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Conferences.Recordings.List.route) }
            Self.record("TwilioContracts1.Accounts.Conferences.Recordings.Get.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Conferences.Recordings.Get.route) }
            Self.record("TwilioContracts1.Accounts.Conferences.Recordings.Update.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Conferences.Recordings.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("TwilioContracts1.Accounts.Conferences.Recordings.Delete.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Conferences.Recordings.Delete.route) }
            Self.record("TwilioContracts1.Accounts.Conferences.Participants.Get.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Conferences.Participants.Get.route) }
            Self.record("TwilioContracts1.Accounts.Conferences.Participants.Update.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Conferences.Participants.Update.route) }
            Self.record("TwilioContracts1.Accounts.Conferences.Participants.Delete.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Conferences.Participants.Delete.route) }
            Self.record("TwilioContracts1.Accounts.Conferences.Participants.List.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Conferences.Participants.List.route) }
            Self.record("TwilioContracts1.Accounts.Conferences.Participants.Create.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.Conferences.Participants.Create.route) }
            Self.record("TwilioContracts1.Accounts.Conferences.List.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Conferences.List.route) }
            Self.record("TwilioContracts1.Accounts.Conferences.Get.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Conferences.Get.route) }
            Self.record("TwilioContracts1.Accounts.Conferences.Update.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Conferences.Update.route) }
            Self.record("TwilioContracts1.Accounts.ConnectApps.Get.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.ConnectApps.Get.route) }
            Self.record("TwilioContracts1.Accounts.ConnectApps.Update.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.ConnectApps.Update.route) }
            Self.record("TwilioContracts1.Accounts.ConnectApps.Delete.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.ConnectApps.Delete.route) }
            Self.record("TwilioContracts1.Accounts.ConnectApps.List.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.ConnectApps.List.route) }
            Self.record("TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Extensions.Get.route", expected: 5) {
                Benchmark.consume(TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Extensions.Get.route)
            }
            Self.record("TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Extensions.List.route", expected: 5) {
                Benchmark.consume(TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Extensions.List.route)
            }
            Self.record("TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.List.route", expected: 4) {
                Benchmark.consume(TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.List.route)
            }
            Self.record("TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Create.route", expected: 4) {
                Benchmark.consume(TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Create.route)
            }
            Self.record("TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Get.route", expected: 4) {
                Benchmark.consume(TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Get.route)
            }
            Self.record("TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Delete.route", expected: 4) {
                Benchmark.consume(TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Delete.route)
            }
            Self.record("TwilioContracts1.Accounts.IncomingPhoneNumbers.Local.List.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.IncomingPhoneNumbers.Local.List.route) }
            Self.record("TwilioContracts1.Accounts.IncomingPhoneNumbers.Local.Create.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.IncomingPhoneNumbers.Local.Create.route) }
            Self.record("TwilioContracts1.Accounts.IncomingPhoneNumbers.Mobile.List.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.IncomingPhoneNumbers.Mobile.List.route) }
            Self.record("TwilioContracts1.Accounts.IncomingPhoneNumbers.Mobile.Create.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.IncomingPhoneNumbers.Mobile.Create.route) }
            Self.record("TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.List.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.List.route) }
            Self.record("TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Create.route", expected: 4) {
                Benchmark.consume(TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Create.route)
            }
            Self.record("TwilioContracts1.Accounts.IncomingPhoneNumbers.List.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.IncomingPhoneNumbers.List.route) }
            Self.record("TwilioContracts1.Accounts.IncomingPhoneNumbers.Create.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.IncomingPhoneNumbers.Create.route) }
            Self.record("TwilioContracts1.Accounts.IncomingPhoneNumbers.Get.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.IncomingPhoneNumbers.Get.route) }
            Self.record("TwilioContracts1.Accounts.IncomingPhoneNumbers.Update.route", expected: 4) { Benchmark.consume(TwilioContracts1.Accounts.IncomingPhoneNumbers.Update.route) }
            Self.record("TwilioContracts1.Accounts.IncomingPhoneNumbers.Delete.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.IncomingPhoneNumbers.Delete.route) }
            Self.record("TwilioContracts1.Accounts.Keys.Get.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Keys.Get.route) }
            Self.record("TwilioContracts1.Accounts.Keys.Update.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Keys.Update.route) }
            Self.record("TwilioContracts1.Accounts.Keys.Delete.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Keys.Delete.route) }
            Self.record("TwilioContracts1.Accounts.Keys.List.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Keys.List.route) }
            Self.record("TwilioContracts1.Accounts.Keys.Create.route", expected: 3) { Benchmark.consume(TwilioContracts1.Accounts.Keys.Create.route) }
        }
    }
#endif
