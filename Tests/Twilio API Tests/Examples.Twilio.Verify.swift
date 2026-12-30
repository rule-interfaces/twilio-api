import Twilio_API_Verify

extension Examples {
    static let verify: [String: Reading] = [
        "verify_v2 verify.v2.service.access_token": reading(Twilio.Verify.ServiceAccessToken.self),
        "verify_v2 verify.v2.service.rate_limit.bucket": reading(Twilio.Verify.ServiceRateLimitBucket.self),
        "verify_v2 verify.v2.service.entity.challenge": reading(Twilio.Verify.ServiceEntityChallenge.self),
        "verify_v2 verify.v2.service.entity": reading(Twilio.Verify.ServiceEntity.self),
        "verify_v2 verify.v2.service.entity.factor": reading(Twilio.Verify.ServiceEntityFactor.self),
        "verify_v2 verify.v2.service.entity.new_factor": reading(Twilio.Verify.ServiceEntityNewFactor.self),
        "verify_v2 verify.v2.form": reading(Twilio.Verify.Form.self),
        "verify_v2 verify.v2.service.messaging_configuration": reading(Twilio.Verify.ServiceMessagingConfiguration.self),
        "verify_v2 verify.v2.service.ait_protection": reading(Twilio.Verify.ServiceAitProtection.self),
        "verify_v2 verify.v2.service.entity.challenge.notification": reading(Twilio.Verify.ServiceEntityChallengeNotification.self),
        "verify_v2 verify.v2.service.rate_limit": reading(Twilio.Verify.ServiceRateLimit.self),
        "verify_v2 verify.v2.safelist": reading(Twilio.Verify.Safelist.self),
        "verify_v2 verify.v2.service": reading(Twilio.Verify.Service.self),
        "verify_v2 verify.v2.service.verification": reading(Twilio.Verify.ServiceVerification.self),
        "verify_v2 verify.v2.verification_attempt": reading(Twilio.Verify.VerificationAttempt.self),
        "verify_v2 verify.v2.verification_attempts_summary": reading(Twilio.Verify.VerificationAttemptsSummary.self),
        "verify_v2 verify.v2.service.verification_check": reading(Twilio.Verify.ServiceVerificationCheck.self),
        "verify_v2 verify.v2.verification_template": reading(Twilio.Verify.VerificationTemplate.self),
        "verify_v2 verify.v2.service.webhook": reading(Twilio.Verify.ServiceWebhook.self),
    ]
}
