#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Preview

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.DependentHostedNumberOrders.List.route", expected: 4) {
                Benchmark.consume(TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.DependentHostedNumberOrders.List.route)
            }
            Self.record("TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.List.route", expected: 3) {
                Benchmark.consume(TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.List.route)
            }
            Self.record("TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Create.route", expected: 3) {
                Benchmark.consume(TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Create.route)
            }
            Self.record("TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Get.route", expected: 3) {
                Benchmark.consume(TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Get.route)
            }
            Self.record("TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Update.route", expected: 3) {
                Benchmark.consume(TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Update.route)
            }
            Self.record("TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Delete.route", expected: 3) {
                Benchmark.consume(TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Delete.route)
            }
            Self.record("TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Get.route", expected: 3) {
                Benchmark.consume(TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Get.route)
            }
            Self.record("TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Update.route", expected: 3) {
                Benchmark.consume(TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Update.route)
            }
            Self.record("TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Delete.route", expected: 3) {
                Benchmark.consume(TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Delete.route)
            }
            Self.record("TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.List.route", expected: 3) {
                Benchmark.consume(TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.List.route)
            }
            Self.record("TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Create.route", expected: 3) {
                Benchmark.consume(TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Create.route)
            }
            Self.record("TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions.Get.route", expected: 3) {
                Benchmark.consume(TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions.Get.route)
            }
            Self.record("TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions.List.route", expected: 3) {
                Benchmark.consume(TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions.List.route)
            }
            Self.record("TwilioPreviewContracts.API.Marketplace.AvailableAddOns.List.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Marketplace.AvailableAddOns.List.route) }
            Self.record("TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Get.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Get.route) }
            Self.record("TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Extensions.Get.route", expected: 3) {
                Benchmark.consume(TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Extensions.Get.route)
            }
            Self.record("TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Extensions.Update.route", expected: 3) {
                Benchmark.consume(TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Extensions.Update.route)
            }
            Self.record("TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Extensions.List.route", expected: 3) {
                Benchmark.consume(TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Extensions.List.route)
            }
            Self.record("TwilioPreviewContracts.API.Marketplace.InstalledAddOns.List.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Marketplace.InstalledAddOns.List.route) }
            Self.record("TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Create.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Create.route) }
            Self.record("TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Get.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Get.route) }
            Self.record("TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Update.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Update.route) }
            Self.record("TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Delete.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Delete.route) }
            Self.record("TwilioPreviewContracts.API.Wireless.Commands.Get.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Wireless.Commands.Get.route) }
            Self.record("TwilioPreviewContracts.API.Wireless.Commands.List.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Wireless.Commands.List.route) }
            Self.record("TwilioPreviewContracts.API.Wireless.Commands.Create.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Wireless.Commands.Create.route) }
            Self.record("TwilioPreviewContracts.API.Wireless.RatePlans.List.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Wireless.RatePlans.List.route) }
            Self.record("TwilioPreviewContracts.API.Wireless.RatePlans.Create.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Wireless.RatePlans.Create.route) }
            Self.record("TwilioPreviewContracts.API.Wireless.RatePlans.Get.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Wireless.RatePlans.Get.route) }
            Self.record("TwilioPreviewContracts.API.Wireless.RatePlans.Update.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Wireless.RatePlans.Update.route) }
            Self.record("TwilioPreviewContracts.API.Wireless.RatePlans.Delete.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Wireless.RatePlans.Delete.route) }
            Self.record("TwilioPreviewContracts.API.Wireless.Sims.Usage.Get.route", expected: 3) { Benchmark.consume(TwilioPreviewContracts.API.Wireless.Sims.Usage.Get.route) }
            Self.record("TwilioPreviewContracts.API.Wireless.Sims.List.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Wireless.Sims.List.route) }
            Self.record("TwilioPreviewContracts.API.Wireless.Sims.Get.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Wireless.Sims.Get.route) }
            Self.record("TwilioPreviewContracts.API.Wireless.Sims.Update.route", expected: 2) { Benchmark.consume(TwilioPreviewContracts.API.Wireless.Sims.Update.route) }
        }
    }
#endif
