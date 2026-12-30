#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Marketplace

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioMarketplaceContracts.API.V1.AvailableAddOns.Extensions.List.route", expected: 3) {
                Benchmark.consume(TwilioMarketplaceContracts.API.V1.AvailableAddOns.Extensions.List.route)
            }
            Self.record("TwilioMarketplaceContracts.API.V1.AvailableAddOns.Extensions.Get.route", expected: 3) {
                Benchmark.consume(TwilioMarketplaceContracts.API.V1.AvailableAddOns.Extensions.Get.route)
            }
            Self.record("TwilioMarketplaceContracts.API.V1.AvailableAddOns.List.route", expected: 2) { Benchmark.consume(TwilioMarketplaceContracts.API.V1.AvailableAddOns.List.route) }
            Self.record("TwilioMarketplaceContracts.API.V1.AvailableAddOns.Get.route", expected: 2) { Benchmark.consume(TwilioMarketplaceContracts.API.V1.AvailableAddOns.Get.route) }
            Self.record("TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.List.route", expected: 3) {
                Benchmark.consume(TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.List.route)
            }
            Self.record("TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Get.route", expected: 3) {
                Benchmark.consume(TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Get.route)
            }
            Self.record("TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Update.route", expected: 3) {
                Benchmark.consume(TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Update.route)
            }
            Self.record("TwilioMarketplaceContracts.API.V1.InstalledAddOns.List.route", expected: 2) { Benchmark.consume(TwilioMarketplaceContracts.API.V1.InstalledAddOns.List.route) }
            Self.record("TwilioMarketplaceContracts.API.V1.InstalledAddOns.Create.route", expected: 2) { Benchmark.consume(TwilioMarketplaceContracts.API.V1.InstalledAddOns.Create.route) }
            Self.record("TwilioMarketplaceContracts.API.V1.InstalledAddOns.Usage.route", expected: 3) { Benchmark.consume(TwilioMarketplaceContracts.API.V1.InstalledAddOns.Usage.route) }
            Self.record("TwilioMarketplaceContracts.API.V1.InstalledAddOns.Get.route", expected: 2) { Benchmark.consume(TwilioMarketplaceContracts.API.V1.InstalledAddOns.Get.route) }
            Self.record("TwilioMarketplaceContracts.API.V1.InstalledAddOns.Update.route", expected: 2) { Benchmark.consume(TwilioMarketplaceContracts.API.V1.InstalledAddOns.Update.route) }
            Self.record("TwilioMarketplaceContracts.API.V1.InstalledAddOns.Delete.route", expected: 2) { Benchmark.consume(TwilioMarketplaceContracts.API.V1.InstalledAddOns.Delete.route) }
            Self.record("TwilioMarketplaceContracts.API.V1.ReferralConversion.Create.route", expected: 3) { Benchmark.consume(TwilioMarketplaceContracts.API.V1.ReferralConversion.Create.route) }
            Self.record("TwilioMarketplaceContracts.API.V1.Listings.Get.route", expected: 2) { Benchmark.consume(TwilioMarketplaceContracts.API.V1.Listings.Get.route) }
            Self.record("TwilioMarketplaceContracts.API.V1.Listings.Create.route", expected: 2) { Benchmark.consume(TwilioMarketplaceContracts.API.V1.Listings.Create.route) }
            Self.record("TwilioMarketplaceContracts.API.V1.Listing.Get.route", expected: 2) { Benchmark.consume(TwilioMarketplaceContracts.API.V1.Listing.Get.route) }
            Self.record("TwilioMarketplaceContracts.API.V1.Listing.Update.route", expected: 2) { Benchmark.consume(TwilioMarketplaceContracts.API.V1.Listing.Update.route) }
        }
    }
#endif
