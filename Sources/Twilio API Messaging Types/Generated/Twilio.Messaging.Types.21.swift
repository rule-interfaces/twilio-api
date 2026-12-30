public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1LinkshorteningMessagingServiceDomainAssociation: Hashable, Sendable, JSON.Coded {
        public var domainSid: String?
        public var messagingServiceSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(domainSid: String? = nil, messagingServiceSid: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.domainSid = domainSid
            self.messagingServiceSid = messagingServiceSid
            self.url = url
        }
    }
}
