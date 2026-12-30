public import Coder
public import IETF_RFC_3986
public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.Service.Compliance {
    public struct Usa2p: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Messaging.Path.V1.Service.Compliance {
    public var usa2p: Twilio.Messaging.Path.V1.Service.Compliance.Usa2p { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Messaging.Path.V1.Service.Compliance.Usa2p {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil,
        xTwilioApiVersion: String? = nil
    ) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Reply.List {
        try await self.contract.v1.services.compliance.usa2p.list(
            serviceSid: self.serviceSid,
            TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken),
            TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.ListHeaders(xTwilioApiVersion: xTwilioApiVersion)
        )
    }

    public func create(
        brandRegistrationSid: String,
        description: String,
        messageFlow: String,
        messageSamples: [String],
        usAppToPersonUsecase: String,
        hasEmbeddedLinks: Bool,
        hasEmbeddedPhone: Bool,
        optInMessage: String? = nil,
        optOutMessage: String? = nil,
        helpMessage: String? = nil,
        optInKeywords: [String]? = nil,
        optOutKeywords: [String]? = nil,
        helpKeywords: [String]? = nil,
        subscriberOptIn: Bool? = nil,
        ageGated: Bool? = nil,
        directLending: Bool? = nil,
        privacyPolicyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        termsAndConditionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        xTwilioApiVersion: String? = nil
    ) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceUsAppToPersonResponse {
        try await self.contract.v1.services.compliance.usa2p.create(
            serviceSid: self.serviceSid,
            TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.CreateHeaders(xTwilioApiVersion: xTwilioApiVersion),
            TwilioMessagingContracts.API.V1.Services.Compliance.Usa2p.Request.Create(
                brandRegistrationSid: brandRegistrationSid,
                description: description,
                messageFlow: messageFlow,
                messageSamples: messageSamples,
                usAppToPersonUsecase: usAppToPersonUsecase,
                hasEmbeddedLinks: hasEmbeddedLinks,
                hasEmbeddedPhone: hasEmbeddedPhone,
                optInMessage: optInMessage,
                optOutMessage: optOutMessage,
                helpMessage: helpMessage,
                optInKeywords: optInKeywords,
                optOutKeywords: optOutKeywords,
                helpKeywords: helpKeywords,
                subscriberOptIn: subscriberOptIn,
                ageGated: ageGated,
                directLending: directLending,
                privacyPolicyUrl: privacyPolicyUrl,
                termsAndConditionsUrl: termsAndConditionsUrl
            )
        )
    }
}
