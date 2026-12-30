public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1DomainDnsValidation: Hashable, Sendable, JSON.Coded {
        public var domainSid: String?
        public var isValid: Bool?
        public var reason: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(domainSid: String? = nil, isValid: Bool? = nil, reason: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.domainSid = domainSid
            self.isValid = isValid
            self.reason = reason
            self.url = url
        }
    }
}
