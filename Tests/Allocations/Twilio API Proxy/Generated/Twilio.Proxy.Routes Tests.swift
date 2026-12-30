#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Proxy

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioProxyContracts.API.V1.Services.Sessions.Interactions.Get.route", expected: 4) {
                Benchmark.consume(TwilioProxyContracts.API.V1.Services.Sessions.Interactions.Get.route)
            }
            Self.record("TwilioProxyContracts.API.V1.Services.Sessions.Interactions.Delete.route", expected: 4) {
                Benchmark.consume(TwilioProxyContracts.API.V1.Services.Sessions.Interactions.Delete.route)
            }
            Self.record("TwilioProxyContracts.API.V1.Services.Sessions.Interactions.List.route", expected: 4) {
                Benchmark.consume(TwilioProxyContracts.API.V1.Services.Sessions.Interactions.List.route)
            }
            Self.record("TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.List.route", expected: 5) {
                Benchmark.consume(TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.List.route)
            }
            Self.record("TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Create.route", expected: 5) {
                Benchmark.consume(TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Create.route)
            }
            Self.record("TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Get.route", expected: 5) {
                Benchmark.consume(TwilioProxyContracts.API.V1.Services.Sessions.Participants.MessageInteractions.Get.route)
            }
            Self.record("TwilioProxyContracts.API.V1.Services.Sessions.Participants.List.route", expected: 4) {
                Benchmark.consume(TwilioProxyContracts.API.V1.Services.Sessions.Participants.List.route)
            }
            Self.record("TwilioProxyContracts.API.V1.Services.Sessions.Participants.Create.route", expected: 4) {
                Benchmark.consume(TwilioProxyContracts.API.V1.Services.Sessions.Participants.Create.route)
            }
            Self.record("TwilioProxyContracts.API.V1.Services.Sessions.Participants.Get.route", expected: 4) {
                Benchmark.consume(TwilioProxyContracts.API.V1.Services.Sessions.Participants.Get.route)
            }
            Self.record("TwilioProxyContracts.API.V1.Services.Sessions.Participants.Delete.route", expected: 4) {
                Benchmark.consume(TwilioProxyContracts.API.V1.Services.Sessions.Participants.Delete.route)
            }
            Self.record("TwilioProxyContracts.API.V1.Services.Sessions.List.route", expected: 3) { Benchmark.consume(TwilioProxyContracts.API.V1.Services.Sessions.List.route) }
            Self.record("TwilioProxyContracts.API.V1.Services.Sessions.Create.route", expected: 3) { Benchmark.consume(TwilioProxyContracts.API.V1.Services.Sessions.Create.route) }
            Self.record("TwilioProxyContracts.API.V1.Services.Sessions.Get.route", expected: 3) { Benchmark.consume(TwilioProxyContracts.API.V1.Services.Sessions.Get.route) }
            Self.record("TwilioProxyContracts.API.V1.Services.Sessions.Update.route", expected: 3) { Benchmark.consume(TwilioProxyContracts.API.V1.Services.Sessions.Update.route) }
            Self.record("TwilioProxyContracts.API.V1.Services.Sessions.Delete.route", expected: 3) { Benchmark.consume(TwilioProxyContracts.API.V1.Services.Sessions.Delete.route) }
            Self.record("TwilioProxyContracts.API.V1.Services.PhoneNumbers.List.route", expected: 3) { Benchmark.consume(TwilioProxyContracts.API.V1.Services.PhoneNumbers.List.route) }
            Self.record("TwilioProxyContracts.API.V1.Services.PhoneNumbers.Create.route", expected: 3) { Benchmark.consume(TwilioProxyContracts.API.V1.Services.PhoneNumbers.Create.route) }
            Self.record("TwilioProxyContracts.API.V1.Services.PhoneNumbers.Get.route", expected: 3) { Benchmark.consume(TwilioProxyContracts.API.V1.Services.PhoneNumbers.Get.route) }
            Self.record("TwilioProxyContracts.API.V1.Services.PhoneNumbers.Update.route", expected: 3) { Benchmark.consume(TwilioProxyContracts.API.V1.Services.PhoneNumbers.Update.route) }
            Self.record("TwilioProxyContracts.API.V1.Services.PhoneNumbers.Delete.route", expected: 3) { Benchmark.consume(TwilioProxyContracts.API.V1.Services.PhoneNumbers.Delete.route) }
            Self.record("TwilioProxyContracts.API.V1.Services.List.route", expected: 2) { Benchmark.consume(TwilioProxyContracts.API.V1.Services.List.route) }
            Self.record("TwilioProxyContracts.API.V1.Services.Create.route", expected: 2) { Benchmark.consume(TwilioProxyContracts.API.V1.Services.Create.route) }
            Self.record("TwilioProxyContracts.API.V1.Services.Get.route", expected: 2) { Benchmark.consume(TwilioProxyContracts.API.V1.Services.Get.route) }
            Self.record("TwilioProxyContracts.API.V1.Services.Update.route", expected: 2) { Benchmark.consume(TwilioProxyContracts.API.V1.Services.Update.route) }
            Self.record("TwilioProxyContracts.API.V1.Services.Delete.route", expected: 2) { Benchmark.consume(TwilioProxyContracts.API.V1.Services.Delete.route) }
        }
    }
#endif
