#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Video

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioVideoContracts.API.V1.Compositions.Get.route", expected: 2) { Benchmark.consume(TwilioVideoContracts.API.V1.Compositions.Get.route) }
            Self.record("TwilioVideoContracts.API.V1.Compositions.Delete.route", expected: 2) { Benchmark.consume(TwilioVideoContracts.API.V1.Compositions.Delete.route) }
            Self.record("TwilioVideoContracts.API.V1.Compositions.List.route", expected: 2) { Benchmark.consume(TwilioVideoContracts.API.V1.Compositions.List.route) }
            Self.record("TwilioVideoContracts.API.V1.Compositions.Create.route", expected: 2) { Benchmark.consume(TwilioVideoContracts.API.V1.Compositions.Create.route) }
            Self.record("TwilioVideoContracts.API.V1.CompositionHooks.Get.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.CompositionHooks.Get.route) }
            Self.record("TwilioVideoContracts.API.V1.CompositionHooks.Update.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.CompositionHooks.Update.route) }
            Self.record("TwilioVideoContracts.API.V1.CompositionHooks.Delete.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.CompositionHooks.Delete.route) }
            Self.record("TwilioVideoContracts.API.V1.CompositionHooks.List.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.CompositionHooks.List.route) }
            Self.record("TwilioVideoContracts.API.V1.CompositionHooks.Create.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.CompositionHooks.Create.route) }
            Self.record("TwilioVideoContracts.API.V1.CompositionSettings.Default.Get.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.CompositionSettings.Default.Get.route) }
            Self.record("TwilioVideoContracts.API.V1.CompositionSettings.Default.Create.route", expected: 3) {
                Benchmark.consume(TwilioVideoContracts.API.V1.CompositionSettings.Default.Create.route)
            }
            Self.record("TwilioVideoContracts.API.V1.Recordings.Get.route", expected: 2) { Benchmark.consume(TwilioVideoContracts.API.V1.Recordings.Get.route) }
            Self.record("TwilioVideoContracts.API.V1.Recordings.Delete.route", expected: 2) { Benchmark.consume(TwilioVideoContracts.API.V1.Recordings.Delete.route) }
            Self.record("TwilioVideoContracts.API.V1.Recordings.List.route", expected: 2) { Benchmark.consume(TwilioVideoContracts.API.V1.Recordings.List.route) }
            Self.record("TwilioVideoContracts.API.V1.RecordingSettings.Default.Get.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.RecordingSettings.Default.Get.route) }
            Self.record("TwilioVideoContracts.API.V1.RecordingSettings.Default.Create.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.RecordingSettings.Default.Create.route) }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks.Get.route", expected: 4) {
                Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks.Get.route)
            }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks.List.route", expected: 4) {
                Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks.List.route)
            }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Participants.SubscribeRules.Get.route", expected: 4) {
                Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Participants.SubscribeRules.Get.route)
            }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Participants.SubscribeRules.Update.route", expected: 4) {
                Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Participants.SubscribeRules.Update.route)
            }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks.Get.route", expected: 4) {
                Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks.Get.route)
            }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks.List.route", expected: 4) {
                Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks.List.route)
            }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Participants.List.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Participants.List.route) }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Participants.Get.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Participants.Get.route) }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Participants.Update.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Participants.Update.route) }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Participants.Anonymize.route", expected: 4) { Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Participants.Anonymize.route) }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Recordings.Get.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Recordings.Get.route) }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Recordings.Delete.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Recordings.Delete.route) }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Recordings.List.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Recordings.List.route) }
            Self.record("TwilioVideoContracts.API.V1.Rooms.RecordingRules.Get.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.RecordingRules.Get.route) }
            Self.record("TwilioVideoContracts.API.V1.Rooms.RecordingRules.Update.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.RecordingRules.Update.route) }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Transcriptions.Get.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Transcriptions.Get.route) }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Transcriptions.Update.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Transcriptions.Update.route) }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Transcriptions.List.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Transcriptions.List.route) }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Transcriptions.Create.route", expected: 3) { Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Transcriptions.Create.route) }
            Self.record("TwilioVideoContracts.API.V1.Rooms.List.route", expected: 2) { Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.List.route) }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Create.route", expected: 2) { Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Create.route) }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Get.route", expected: 2) { Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Get.route) }
            Self.record("TwilioVideoContracts.API.V1.Rooms.Update.route", expected: 2) { Benchmark.consume(TwilioVideoContracts.API.V1.Rooms.Update.route) }
        }
    }
#endif
