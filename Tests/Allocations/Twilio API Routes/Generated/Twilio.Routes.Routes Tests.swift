#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Routes

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioRoutesContracts.API.V2.PhoneNumbers.Get.route", expected: 2) { Benchmark.consume(TwilioRoutesContracts.API.V2.PhoneNumbers.Get.route) }
            Self.record("TwilioRoutesContracts.API.V2.PhoneNumbers.Update.route", expected: 2) { Benchmark.consume(TwilioRoutesContracts.API.V2.PhoneNumbers.Update.route) }
            Self.record("TwilioRoutesContracts.API.V2.SipDomains.Get.route", expected: 2) { Benchmark.consume(TwilioRoutesContracts.API.V2.SipDomains.Get.route) }
            Self.record("TwilioRoutesContracts.API.V2.SipDomains.Update.route", expected: 2) { Benchmark.consume(TwilioRoutesContracts.API.V2.SipDomains.Update.route) }
            Self.record("TwilioRoutesContracts.API.V2.Trunks.Get.route", expected: 2) { Benchmark.consume(TwilioRoutesContracts.API.V2.Trunks.Get.route) }
            Self.record("TwilioRoutesContracts.API.V2.Trunks.Update.route", expected: 2) { Benchmark.consume(TwilioRoutesContracts.API.V2.Trunks.Update.route) }
            Self.record("TwilioRoutesContracts.API.V3.PhoneNumbers.Get.route", expected: 2) { Benchmark.consume(TwilioRoutesContracts.API.V3.PhoneNumbers.Get.route) }
            Self.record("TwilioRoutesContracts.API.V3.PhoneNumbers.Update.route", expected: 2) { Benchmark.consume(TwilioRoutesContracts.API.V3.PhoneNumbers.Update.route) }
            Self.record("TwilioRoutesContracts.API.V3.ShortCodes.Get.route", expected: 2) { Benchmark.consume(TwilioRoutesContracts.API.V3.ShortCodes.Get.route) }
            Self.record("TwilioRoutesContracts.API.V3.ShortCodes.Update.route", expected: 2) { Benchmark.consume(TwilioRoutesContracts.API.V3.ShortCodes.Update.route) }
        }
    }
#endif
