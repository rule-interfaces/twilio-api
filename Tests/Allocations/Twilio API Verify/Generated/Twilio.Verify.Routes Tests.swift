#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Verify

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioVerifyContracts.API.V2.Services.AccessTokens.Create.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.AccessTokens.Create.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.AccessTokens.Get.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.AccessTokens.Get.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.List.route", expected: 4) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.List.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Create.route", expected: 4) {
                Benchmark.consume(TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Create.route)
            }
            Self.record("TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Get.route", expected: 4) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Get.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Update.route", expected: 4) {
                Benchmark.consume(TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Update.route)
            }
            Self.record("TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Delete.route", expected: 4) {
                Benchmark.consume(TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Delete.route)
            }
            Self.record("TwilioVerifyContracts.API.V2.Services.RateLimits.List.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.RateLimits.List.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.RateLimits.Create.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.RateLimits.Create.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.RateLimits.Get.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.RateLimits.Get.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.RateLimits.Update.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.RateLimits.Update.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.RateLimits.Delete.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.RateLimits.Delete.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Entities.Challenges.List.route", expected: 4) {
                Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Entities.Challenges.List.route)
            }
            Self.record("TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Create.route", expected: 4) {
                Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Create.route)
            }
            Self.record("TwilioVerifyContracts.API.V2.Services.Entities.Challenges.CreateNotification.route", expected: 5) {
                Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Entities.Challenges.CreateNotification.route)
            }
            Self.record("TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Get.route", expected: 4) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Get.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Update.route", expected: 4) {
                Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Entities.Challenges.Update.route)
            }
            Self.record("TwilioVerifyContracts.API.V2.Services.Entities.Factors.Get.route", expected: 4) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Entities.Factors.Get.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Entities.Factors.Update.route", expected: 4) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Entities.Factors.Update.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Entities.Factors.Delete.route", expected: 4) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Entities.Factors.Delete.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Entities.Factors.List.route", expected: 4) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Entities.Factors.List.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Entities.Factors.Create.route", expected: 4) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Entities.Factors.Create.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Entities.List.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Entities.List.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Entities.Create.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Entities.Create.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Entities.Get.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Entities.Get.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Entities.Delete.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Entities.Delete.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.List.route", expected: 3) {
                Benchmark.consume(TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.List.route)
            }
            Self.record("TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Create.route", expected: 3) {
                Benchmark.consume(TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Create.route)
            }
            Self.record("TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Get.route", expected: 3) {
                Benchmark.consume(TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Get.route)
            }
            Self.record("TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Update.route", expected: 3) {
                Benchmark.consume(TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Update.route)
            }
            Self.record("TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Delete.route", expected: 3) {
                Benchmark.consume(TwilioVerifyContracts.API.V2.Services.MessagingConfigurations.Delete.route)
            }
            Self.record("TwilioVerifyContracts.API.V2.Services.AitProtection.Get.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.AitProtection.Get.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.AitProtection.Update.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.AitProtection.Update.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Verifications.Create.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Verifications.Create.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Verifications.Get.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Verifications.Get.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Verifications.Update.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Verifications.Update.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Webhooks.List.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Webhooks.List.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Webhooks.Create.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Webhooks.Create.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Webhooks.Get.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Webhooks.Get.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Webhooks.Update.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Webhooks.Update.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Webhooks.Delete.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Webhooks.Delete.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Create.route", expected: 3) {
                Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Passkeys.VerifyFactor.Create.route)
            }
            Self.record("TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Create.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Passkeys.Factors.Create.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Create.route", expected: 3) {
                Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Passkeys.Challenges.Create.route)
            }
            Self.record("TwilioVerifyContracts.API.V2.Services.Passkeys.ApproveChallenge.Create.route", expected: 4) {
                Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Passkeys.ApproveChallenge.Create.route)
            }
            Self.record("TwilioVerifyContracts.API.V2.Services.List.route", expected: 2) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.List.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Create.route", expected: 2) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Create.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.VerificationCheck.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.VerificationCheck.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Get.route", expected: 2) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Get.route) }
            Self.record("TwilioVerifyContracts.API.V2.Services.Update.route", expected: 2) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("TwilioVerifyContracts.API.V2.Services.Delete.route", expected: 2) { Benchmark.consume(TwilioVerifyContracts.API.V2.Services.Delete.route) }
            Self.record("TwilioVerifyContracts.API.V2.Forms.Get.route", expected: 2) { Benchmark.consume(TwilioVerifyContracts.API.V2.Forms.Get.route) }
            Self.record("TwilioVerifyContracts.API.V2.SafeList.Numbers.Create.route", expected: 2) { Benchmark.consume(TwilioVerifyContracts.API.V2.SafeList.Numbers.Create.route) }
            Self.record("TwilioVerifyContracts.API.V2.SafeList.Numbers.Get.route", expected: 2) { Benchmark.consume(TwilioVerifyContracts.API.V2.SafeList.Numbers.Get.route) }
            Self.record("TwilioVerifyContracts.API.V2.SafeList.Numbers.Delete.route", expected: 2) { Benchmark.consume(TwilioVerifyContracts.API.V2.SafeList.Numbers.Delete.route) }
            Self.record("TwilioVerifyContracts.API.V2.Attempts.Summary.Get.route", expected: 2) { Benchmark.consume(TwilioVerifyContracts.API.V2.Attempts.Summary.Get.route) }
            Self.record("TwilioVerifyContracts.API.V2.Attempts.List.route", expected: 2) { Benchmark.consume(TwilioVerifyContracts.API.V2.Attempts.List.route) }
            Self.record("TwilioVerifyContracts.API.V2.Attempts.Get.route", expected: 3) { Benchmark.consume(TwilioVerifyContracts.API.V2.Attempts.Get.route) }
            Self.record("TwilioVerifyContracts.API.V2.Templates.List.route", expected: 2) { Benchmark.consume(TwilioVerifyContracts.API.V2.Templates.List.route) }
        }
    }
#endif
