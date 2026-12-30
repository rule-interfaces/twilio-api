#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Sync

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioSyncContracts.API.V1.Services.Documents.Permissions.Get.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Documents.Permissions.Get.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Documents.Permissions.Update.route", expected: 4) {
                Benchmark.consume(TwilioSyncContracts.API.V1.Services.Documents.Permissions.Update.route)
            }
            Self.record("TwilioSyncContracts.API.V1.Services.Documents.Permissions.Delete.route", expected: 4) {
                Benchmark.consume(TwilioSyncContracts.API.V1.Services.Documents.Permissions.Delete.route)
            }
            Self.record("TwilioSyncContracts.API.V1.Services.Documents.Permissions.List.route", expected: 4) {
                Benchmark.consume(TwilioSyncContracts.API.V1.Services.Documents.Permissions.List.route)
            }
            Self.record("TwilioSyncContracts.API.V1.Services.Documents.List.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Documents.List.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Documents.Create.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Documents.Create.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Documents.Get.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Documents.Get.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Documents.Update.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Documents.Update.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Documents.Delete.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Documents.Delete.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Streams.CreateMessage.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Streams.CreateMessage.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Streams.List.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Streams.List.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Streams.Create.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Streams.Create.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Streams.Get.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Streams.Get.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Streams.Update.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Streams.Update.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Streams.Delete.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Streams.Delete.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Lists.Items.Get.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Lists.Items.Get.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Lists.Items.Update.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Lists.Items.Update.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Lists.Items.Delete.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Lists.Items.Delete.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Lists.Items.List.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Lists.Items.List.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Lists.Items.Create.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Lists.Items.Create.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Lists.Permissions.Get.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Lists.Permissions.Get.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Lists.Permissions.Update.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Lists.Permissions.Update.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Lists.Permissions.Delete.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Lists.Permissions.Delete.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Lists.Permissions.List.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Lists.Permissions.List.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Lists.List.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Lists.List.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Lists.Create.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Lists.Create.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Lists.Get.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Lists.Get.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Lists.Update.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Lists.Update.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Lists.Delete.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Lists.Delete.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Maps.Items.Get.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Maps.Items.Get.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Maps.Items.Update.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Maps.Items.Update.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Maps.Items.Delete.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Maps.Items.Delete.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Maps.Items.List.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Maps.Items.List.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Maps.Items.Create.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Maps.Items.Create.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Maps.Permissions.Get.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Maps.Permissions.Get.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Maps.Permissions.Update.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Maps.Permissions.Update.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Maps.Permissions.Delete.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Maps.Permissions.Delete.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Maps.Permissions.List.route", expected: 4) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Maps.Permissions.List.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Maps.List.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Maps.List.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Maps.Create.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Maps.Create.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Maps.Get.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Maps.Get.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Maps.Update.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Maps.Update.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Maps.Delete.route", expected: 3) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Maps.Delete.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.List.route", expected: 2) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.List.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Create.route", expected: 2) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Create.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Get.route", expected: 2) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Get.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Update.route", expected: 2) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Update.route) }
            Self.record("TwilioSyncContracts.API.V1.Services.Delete.route", expected: 2) { Benchmark.consume(TwilioSyncContracts.API.V1.Services.Delete.route) }
        }
    }
#endif
