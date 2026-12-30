#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Bulkexports

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioBulkexportsContracts.API.V1.Exports.Days.Get.route", expected: 3) { Benchmark.consume(TwilioBulkexportsContracts.API.V1.Exports.Days.Get.route) }
            Self.record("TwilioBulkexportsContracts.API.V1.Exports.Days.List.route", expected: 4) { Benchmark.consume(TwilioBulkexportsContracts.API.V1.Exports.Days.List.route) }
            Self.record("TwilioBulkexportsContracts.API.V1.Exports.Configuration.Get.route", expected: 4) { Benchmark.consume(TwilioBulkexportsContracts.API.V1.Exports.Configuration.Get.route) }
            Self.record("TwilioBulkexportsContracts.API.V1.Exports.Configuration.Update.route", expected: 3) {
                Benchmark.consume(TwilioBulkexportsContracts.API.V1.Exports.Configuration.Update.route)
            }
            Self.record("TwilioBulkexportsContracts.API.V1.Exports.Jobs.List.route", expected: 4) { Benchmark.consume(TwilioBulkexportsContracts.API.V1.Exports.Jobs.List.route) }
            Self.record("TwilioBulkexportsContracts.API.V1.Exports.Jobs.Create.route", expected: 3) { Benchmark.consume(TwilioBulkexportsContracts.API.V1.Exports.Jobs.Create.route) }
            Self.record("TwilioBulkexportsContracts.API.V1.Exports.Jobs.Get.route", expected: 2) { Benchmark.consume(TwilioBulkexportsContracts.API.V1.Exports.Jobs.Get.route) }
            Self.record("TwilioBulkexportsContracts.API.V1.Exports.Jobs.Delete.route", expected: 2) { Benchmark.consume(TwilioBulkexportsContracts.API.V1.Exports.Jobs.Delete.route) }
            Self.record("TwilioBulkexportsContracts.API.V1.Exports.Get.route", expected: 2) { Benchmark.consume(TwilioBulkexportsContracts.API.V1.Exports.Get.route) }
        }
    }
#endif
