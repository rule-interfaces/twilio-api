public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Trusthub_Types

extension TwilioTrusthubContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct A2PCampaignRegistrations: A2PCampaignRegistrations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioTrusthubContracts.API.V1.A2PCampaignRegistrations.Request.Create) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.A2pEmbeddedSession
            func createEmbeddedSession(id: String) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.A2pEmbeddedSession
        }
    }
}

extension TwilioTrusthubContracts.API.V1.A2PCampaignRegistrations: HTTP.Interface {}

extension TwilioTrusthubContracts.API.V1.A2PCampaignRegistrations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/A2PCampaignRegistrations"
        HTTP.Body.json(TwilioTrusthubContracts.API.V1.A2PCampaignRegistrations.Request.Create.self)
    }
}

extension TwilioTrusthubContracts.API.V1.A2PCampaignRegistrations.CreateEmbeddedSession: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/A2PCampaignRegistrations"
        \.id
        "EmbeddedSessions"
    }
}

extension TwilioTrusthubContracts.API.V1.A2PCampaignRegistrations {
    public enum Request {}
}

extension TwilioTrusthubContracts.API.V1.A2PCampaignRegistrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("a2pBrandRegistrationSid")
        public var a2pBrandRegistrationSid: String
        @Named("messagingServiceSid")
        public var messagingServiceSid: String?
        @Named("themeSetId")
        public var themeSetId: String?
        @Named("useCaseCategories")
        public var useCaseCategories: [String]?
        @Named("useCaseDescription")
        public var useCaseDescription: String?
        @Named("useCaseSampleMessage1")
        public var useCaseSampleMessage1: String?
        @Named("useCaseSampleMessage2")
        public var useCaseSampleMessage2: String?
        @Named("useCaseSampleMessage3")
        public var useCaseSampleMessage3: String?
        @Named("useCaseSampleMessage4")
        public var useCaseSampleMessage4: String?
        @Named("useCaseSampleMessage5")
        public var useCaseSampleMessage5: String?
        @Named("useCaseOptInTypes")
        public var useCaseOptInTypes: [String]?
        @Named("useCaseOptInDescription")
        public var useCaseOptInDescription: String?
        @Named("hasEmbeddedLinks")
        public var hasEmbeddedLinks: Bool?
        @Named("hasEmbeddedPhone")
        public var hasEmbeddedPhone: Bool?
        @Named("embeddedUrlSample")
        public var embeddedUrlSample: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("directLending")
        public var directLending: Bool?
        @Named("ageGated")
        public var ageGated: Bool?
        @Named("privacyPolicyUrl")
        public var privacyPolicyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("termsAndConditionsUrl")
        public var termsAndConditionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("optInKeywords")
        public var optInKeywords: [String]?
        @Named("optInMessageSample")
        public var optInMessageSample: String?
        @Named("optOutKeywords")
        public var optOutKeywords: [String]?
        @Named("optOutMessageSample")
        public var optOutMessageSample: String?
        @Named("helpKeywords")
        public var helpKeywords: [String]?
        @Named("helpMessageSample")
        public var helpMessageSample: String?

        public init(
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
        ) {
            self.a2pBrandRegistrationSid = a2pBrandRegistrationSid
            self.messagingServiceSid = messagingServiceSid
            self.themeSetId = themeSetId
            self.useCaseCategories = useCaseCategories
            self.useCaseDescription = useCaseDescription
            self.useCaseSampleMessage1 = useCaseSampleMessage1
            self.useCaseSampleMessage2 = useCaseSampleMessage2
            self.useCaseSampleMessage3 = useCaseSampleMessage3
            self.useCaseSampleMessage4 = useCaseSampleMessage4
            self.useCaseSampleMessage5 = useCaseSampleMessage5
            self.useCaseOptInTypes = useCaseOptInTypes
            self.useCaseOptInDescription = useCaseOptInDescription
            self.hasEmbeddedLinks = hasEmbeddedLinks
            self.hasEmbeddedPhone = hasEmbeddedPhone
            self.embeddedUrlSample = embeddedUrlSample
            self.directLending = directLending
            self.ageGated = ageGated
            self.privacyPolicyUrl = privacyPolicyUrl
            self.termsAndConditionsUrl = termsAndConditionsUrl
            self.optInKeywords = optInKeywords
            self.optInMessageSample = optInMessageSample
            self.optOutKeywords = optOutKeywords
            self.optOutMessageSample = optOutMessageSample
            self.helpKeywords = helpKeywords
            self.helpMessageSample = helpMessageSample
        }
    }
}
