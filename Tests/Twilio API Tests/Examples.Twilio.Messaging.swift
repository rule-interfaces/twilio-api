import Twilio_API_Messaging

extension Examples {
    static let messaging: [String: Reading] = [
        "messaging_v1 messaging.v1.service.alpha_sender": reading(Twilio.Messaging.V1ServiceAlphaSender.self),
        "messaging_v1 messaging.v1.brand_registrations.brand_registration_otp": reading(Twilio.Messaging.V1BrandRegistrationsBrandRegistrationOtp.self),
        "messaging_v1 messaging.v1.brand_registrations": reading(Twilio.Messaging.V1BrandRegistrations.self),
        "messaging_v1 messaging.v1.brand_registrations.brand_vetting": reading(Twilio.Messaging.V1BrandRegistrationsBrandVetting.self),
        "messaging_v1 messaging.v1.service.channel_sender": reading(Twilio.Messaging.V1ServiceChannelSender.self),
        "messaging_v1 messaging.v1.service.destination_alpha_sender": reading(Twilio.Messaging.V1ServiceDestinationAlphaSender.self),
        "messaging_v1 messaging.v1.domain_cert_v4": reading(Twilio.Messaging.V1DomainCertV4.self),
        "messaging_v1 messaging.v1.domain_config": reading(Twilio.Messaging.V1DomainConfig.self),
        "messaging_v1 messaging.v1.domain_config_messaging_service": reading(Twilio.Messaging.V1DomainConfigMessagingService.self),
        "messaging_v1 messaging.v1.domain_dns_validation": reading(Twilio.Messaging.V1DomainDnsValidation.self),
        "messaging_v1 messaging.v1.external_campaign": reading(Twilio.Messaging.V1ExternalCampaign.self),
        "messaging_v1 messaging.v1.linkshortening_messaging_service": reading(Twilio.Messaging.V1LinkshorteningMessagingService.self),
        "messaging_v1 messaging.v1.linkshortening_messaging_service_domain_association": reading(Twilio.Messaging.V1LinkshorteningMessagingServiceDomainAssociation.self),
        "messaging_v1 messaging.v1.service.phone_number": reading(Twilio.Messaging.V1ServicePhoneNumber.self),
        "messaging_v1 messaging.v1.request_managed_cert": reading(Twilio.Messaging.V1RequestManagedCert.self),
        "messaging_v1 messaging.v1.service": reading(Twilio.Messaging.V1Service.self),
        "messaging_v1 messaging.v1.service.short_code": reading(Twilio.Messaging.V1ServiceShortCode.self),
        "messaging_v1 messaging.v1.tollfree_verification": reading(Twilio.Messaging.V1TollfreeVerification.self),
        "messaging_v1 messaging.v1.service.us_app_to_person_response": reading(Twilio.Messaging.V1ServiceUsAppToPersonResponse.self),
        "messaging_v1 messaging.v1.service.us_app_to_person_usecase": reading(Twilio.Messaging.V1ServiceUsAppToPersonUsecase.self),
        "messaging_v1 messaging.v1.usecase": reading(Twilio.Messaging.V1Usecase.self),
        "messaging_v2 messaging.v2.channels_sender_response": reading(Twilio.Messaging.V2ChannelsSenderResponse.self),
        "messaging_v2 messaging.v2.channels_sender_update_response": reading(Twilio.Messaging.V2ChannelsSenderUpdateResponse.self),
        "messaging_v2 messaging.v2.domain_cert_v4": reading(Twilio.Messaging.V2DomainCertV4.self),
        "messaging_v3 MessageCostEstimateResponse": reading(Twilio.Messaging.MessageCostEstimateResponse.self),
    ]
}
