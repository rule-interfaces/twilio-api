#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Messaging

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioMessagingContracts.API.V1.Services.AlphaSenders.List.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.AlphaSenders.List.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.AlphaSenders.Create.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.AlphaSenders.Create.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.AlphaSenders.Get.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.AlphaSenders.Get.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.AlphaSenders.Delete.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.AlphaSenders.Delete.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.List.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.List.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Create.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Create.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Get.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Get.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Delete.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Delete.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.Services.PreregisteredUsa2p.Create.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.Services.PreregisteredUsa2p.Create.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.Services.PhoneNumbers.List.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.PhoneNumbers.List.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.PhoneNumbers.Create.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.PhoneNumbers.Create.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.PhoneNumbers.Get.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.PhoneNumbers.Get.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.PhoneNumbers.Delete.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.PhoneNumbers.Delete.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.ShortCodes.List.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.ShortCodes.List.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.ShortCodes.Create.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.ShortCodes.Create.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.ShortCodes.Get.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.ShortCodes.Get.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.ShortCodes.Delete.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.ShortCodes.Delete.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.Usecases.Get.route", expected: 2) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.Usecases.Get.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.ChannelSenders.List.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.ChannelSenders.List.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.ChannelSenders.Create.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.Services.ChannelSenders.Create.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.Services.ChannelSenders.Get.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.ChannelSenders.Get.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.ChannelSenders.Delete.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.Services.ChannelSenders.Delete.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Usecases.Get.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Usecases.Get.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.List.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.List.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Create.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Create.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Get.route", expected: 4) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Get.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Update.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Update.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Delete.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Delete.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.Services.List.route", expected: 2) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.List.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.Create.route", expected: 2) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.Create.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.Get.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.Get.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.Update.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.Update.route) }
            Self.record("TwilioMessagingContracts.API.V1.Services.Delete.route", expected: 2) { Benchmark.consume(TwilioMessagingContracts.API.V1.Services.Delete.route) }
            Self.record("TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.List.route", expected: 4) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.List.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Create.route", expected: 4) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Create.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Get.route", expected: 4) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Get.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.SmsOtp.route", expected: 4) { Benchmark.consume(TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.SmsOtp.route) }
            Self.record("TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.List.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.List.route) }
            Self.record("TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Create.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Create.route) }
            Self.record("TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Get.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Get.route) }
            Self.record("TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Update.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Update.route) }
            Self.record("TwilioMessagingContracts.API.V1.Deactivations.Get.route", expected: 2) { Benchmark.consume(TwilioMessagingContracts.API.V1.Deactivations.Get.route) }
            Self.record("TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate.Get.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate.Get.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate.Update.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate.Update.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate.Delete.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.LinkShortening.Domains.Certificate.Delete.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.LinkShortening.Domains.Config.Get.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.LinkShortening.Domains.Config.Get.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.LinkShortening.Domains.Config.Update.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.LinkShortening.Domains.Config.Update.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.LinkShortening.Domains.ValidateDns.Get.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.LinkShortening.Domains.ValidateDns.Get.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.LinkShortening.Domains.MessagingServices.Create.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.LinkShortening.Domains.MessagingServices.Create.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.LinkShortening.Domains.MessagingServices.Delete.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.LinkShortening.Domains.MessagingServices.Delete.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("TwilioMessagingContracts.API.V1.LinkShortening.Domains.RequestManagedCert.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.LinkShortening.Domains.RequestManagedCert.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.LinkShortening.MessagingService.DomainConfig.Get.route", expected: 4) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.LinkShortening.MessagingService.DomainConfig.Get.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.LinkShortening.MessagingServices.Domain.Get.route", expected: 4) {
                Benchmark.consume(TwilioMessagingContracts.API.V1.LinkShortening.MessagingServices.Domain.Get.route)
            }
            Self.record("TwilioMessagingContracts.API.V1.Tollfree.Verifications.Get.route", expected: 2) { Benchmark.consume(TwilioMessagingContracts.API.V1.Tollfree.Verifications.Get.route) }
            Self.record("TwilioMessagingContracts.API.V1.Tollfree.Verifications.Update.route", expected: 2) { Benchmark.consume(TwilioMessagingContracts.API.V1.Tollfree.Verifications.Update.route) }
            Self.record("TwilioMessagingContracts.API.V1.Tollfree.Verifications.Delete.route", expected: 2) { Benchmark.consume(TwilioMessagingContracts.API.V1.Tollfree.Verifications.Delete.route) }
            Self.record("TwilioMessagingContracts.API.V1.Tollfree.Verifications.List.route", expected: 2) { Benchmark.consume(TwilioMessagingContracts.API.V1.Tollfree.Verifications.List.route) }
            Self.record("TwilioMessagingContracts.API.V1.Tollfree.Verifications.Create.route", expected: 2) { Benchmark.consume(TwilioMessagingContracts.API.V1.Tollfree.Verifications.Create.route) }
            Self.record("TwilioMessagingContracts.API.V2.Indicators.Typing.Create.route", expected: 2) { Benchmark.consume(TwilioMessagingContracts.API.V2.Indicators.Typing.Create.route) }
            Self.record("TwilioMessagingContracts.API.V2.Channels.Senders.List.route", expected: 2) { Benchmark.consume(TwilioMessagingContracts.API.V2.Channels.Senders.List.route) }
            Self.record("TwilioMessagingContracts.API.V2.Channels.Senders.Create.route", expected: 2) { Benchmark.consume(TwilioMessagingContracts.API.V2.Channels.Senders.Create.route) }
            Self.record("TwilioMessagingContracts.API.V2.Channels.Senders.Get.route", expected: 2) { Benchmark.consume(TwilioMessagingContracts.API.V2.Channels.Senders.Get.route) }
            Self.record("TwilioMessagingContracts.API.V2.Channels.Senders.Update.route", expected: 2) { Benchmark.consume(TwilioMessagingContracts.API.V2.Channels.Senders.Update.route) }
            Self.record("TwilioMessagingContracts.API.V2.Channels.Senders.Delete.route", expected: 2) { Benchmark.consume(TwilioMessagingContracts.API.V2.Channels.Senders.Delete.route) }
            Self.record("TwilioMessagingContracts.API.V2.LinkShortening.Domains.Certificate.Get.route", expected: 3) {
                Benchmark.consume(TwilioMessagingContracts.API.V2.LinkShortening.Domains.Certificate.Get.route)
            }
            Self.record("TwilioMessagingContracts.API.V3.Indicators.Typing.Create.route", expected: 2) { Benchmark.consume(TwilioMessagingContracts.API.V3.Indicators.Typing.Create.route) }
            Self.record("TwilioMessagingContracts.API.V3.MessageCostEstimate.Get.route", expected: 3) { Benchmark.consume(TwilioMessagingContracts.API.V3.MessageCostEstimate.Get.route) }
        }
    }
#endif
