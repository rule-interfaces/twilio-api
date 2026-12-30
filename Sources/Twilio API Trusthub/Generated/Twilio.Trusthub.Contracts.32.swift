public import Coder
public import IETF_RFC_3986
public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct A2PCampaignRegistrations: Sendable {
        package let contract: TwilioTrusthubContracts.API
    }
}

extension Twilio.Trusthub.Path.V1 {
    public var a2PCampaignRegistrations: Twilio.Trusthub.Path.V1.A2PCampaignRegistrations { .init(contract: contract) }
}

extension Twilio.Trusthub.Path.V1.A2PCampaignRegistrations {
    public func create(
        a2pBrandRegistrationSid: String,
        messagingServiceSid: String? = nil,
        themeSetId: String? = nil,
        useCaseCategories: [String]? = nil,
        useCaseDescription: String? = nil,
        useCaseSampleMessage1: String? = nil,
        useCaseSampleMessage2: String? = nil,
        useCaseSampleMessage3: String? = nil,
        useCaseSampleMessage4: String? = nil,
        useCaseSampleMessage5: String? = nil,
        useCaseOptInTypes: [String]? = nil,
        useCaseOptInDescription: String? = nil,
        hasEmbeddedLinks: Bool? = nil,
        hasEmbeddedPhone: Bool? = nil,
        embeddedUrlSample: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        directLending: Bool? = nil,
        ageGated: Bool? = nil,
        privacyPolicyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        termsAndConditionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        optInKeywords: [String]? = nil,
        optInMessageSample: String? = nil,
        optOutKeywords: [String]? = nil,
        optOutMessageSample: String? = nil,
        helpKeywords: [String]? = nil,
        helpMessageSample: String? = nil
    ) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.A2pEmbeddedSession {
        try await self.contract.v1.a2PCampaignRegistrations.create(
            TwilioTrusthubContracts.API.V1.A2PCampaignRegistrations.Request.Create(
                a2pBrandRegistrationSid: a2pBrandRegistrationSid,
                messagingServiceSid: messagingServiceSid,
                themeSetId: themeSetId,
                useCaseCategories: useCaseCategories,
                useCaseDescription: useCaseDescription,
                useCaseSampleMessage1: useCaseSampleMessage1,
                useCaseSampleMessage2: useCaseSampleMessage2,
                useCaseSampleMessage3: useCaseSampleMessage3,
                useCaseSampleMessage4: useCaseSampleMessage4,
                useCaseSampleMessage5: useCaseSampleMessage5,
                useCaseOptInTypes: useCaseOptInTypes,
                useCaseOptInDescription: useCaseOptInDescription,
                hasEmbeddedLinks: hasEmbeddedLinks,
                hasEmbeddedPhone: hasEmbeddedPhone,
                embeddedUrlSample: embeddedUrlSample,
                directLending: directLending,
                ageGated: ageGated,
                privacyPolicyUrl: privacyPolicyUrl,
                termsAndConditionsUrl: termsAndConditionsUrl,
                optInKeywords: optInKeywords,
                optInMessageSample: optInMessageSample,
                optOutKeywords: optOutKeywords,
                optOutMessageSample: optOutMessageSample,
                helpKeywords: helpKeywords,
                helpMessageSample: helpMessageSample
            )
        )
    }
}
