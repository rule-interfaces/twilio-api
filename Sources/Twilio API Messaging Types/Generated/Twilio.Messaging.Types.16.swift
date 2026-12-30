public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1DomainConfig: Hashable, Sendable, JSON.Coded {
        public var domainSid: String?
        public var configSid: String?
        public var fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var continueOnFailure: Bool?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var disableHttps: Bool?

        public init(
            domainSid: String? = nil,
            configSid: String? = nil,
            fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            continueOnFailure: Bool? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            disableHttps: Bool? = nil
        ) {
            self.domainSid = domainSid
            self.configSid = configSid
            self.fallbackUrl = fallbackUrl
            self.callbackUrl = callbackUrl
            self.continueOnFailure = continueOnFailure
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.disableHttps = disableHttps
        }
    }
}
