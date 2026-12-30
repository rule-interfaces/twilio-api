public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceUsAppToPersonV2: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var brandRegistrationSid: String?
        public var messagingServiceSid: String?
        public var description: String?
        public var messageSamples: [String]?
        public var usAppToPersonUsecase: String?
        public var hasEmbeddedLinks: Bool?
        public var hasEmbeddedPhone: Bool?
        public var subscriberOptIn: Bool?
        public var ageGated: Bool?
        public var directLending: Bool?
        public var campaignStatus: String?
        public var campaignId: String?
        public var isExternallyRegistered: Bool?
        public var rateLimits: JSON?
        public var messageFlow: String?
        public var optInMessage: String?
        public var optOutMessage: String?
        public var helpMessage: String?
        public var optInKeywords: [String]?
        public var optOutKeywords: [String]?
        public var helpKeywords: [String]?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var mock: Bool?
        public var errors: [JSON]?
        public var privacyPolicyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var termsAndConditionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            brandRegistrationSid: String? = nil,
            messagingServiceSid: String? = nil,
            description: String? = nil,
            messageSamples: [String]? = nil,
            usAppToPersonUsecase: String? = nil,
            hasEmbeddedLinks: Bool? = nil,
            hasEmbeddedPhone: Bool? = nil,
            subscriberOptIn: Bool? = nil,
            ageGated: Bool? = nil,
            directLending: Bool? = nil,
            campaignStatus: String? = nil,
            campaignId: String? = nil,
            isExternallyRegistered: Bool? = nil,
            rateLimits: JSON? = nil,
            messageFlow: String? = nil,
            optInMessage: String? = nil,
            optOutMessage: String? = nil,
            helpMessage: String? = nil,
            optInKeywords: [String]? = nil,
            optOutKeywords: [String]? = nil,
            helpKeywords: [String]? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            mock: Bool? = nil,
            errors: [JSON]? = nil,
            privacyPolicyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            termsAndConditionsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.brandRegistrationSid = brandRegistrationSid
            self.messagingServiceSid = messagingServiceSid
            self.description = description
            self.messageSamples = messageSamples
            self.usAppToPersonUsecase = usAppToPersonUsecase
            self.hasEmbeddedLinks = hasEmbeddedLinks
            self.hasEmbeddedPhone = hasEmbeddedPhone
            self.subscriberOptIn = subscriberOptIn
            self.ageGated = ageGated
            self.directLending = directLending
            self.campaignStatus = campaignStatus
            self.campaignId = campaignId
            self.isExternallyRegistered = isExternallyRegistered
            self.rateLimits = rateLimits
            self.messageFlow = messageFlow
            self.optInMessage = optInMessage
            self.optOutMessage = optOutMessage
            self.helpMessage = helpMessage
            self.optInKeywords = optInKeywords
            self.optOutKeywords = optOutKeywords
            self.helpKeywords = helpKeywords
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.mock = mock
            self.errors = errors
            self.privacyPolicyUrl = privacyPolicyUrl
            self.termsAndConditionsUrl = termsAndConditionsUrl
        }
    }
}
