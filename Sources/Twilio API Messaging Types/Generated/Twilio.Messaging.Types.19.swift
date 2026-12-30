public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1RequestManagedCert: Hashable, Sendable, JSON.Coded {
        public var domainSid: String?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateExpires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var domainName: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var certificateSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var managed: Bool?
        public var requesting: Bool?

        public init(
            domainSid: String? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateExpires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            domainName: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            certificateSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            managed: Bool? = nil,
            requesting: Bool? = nil
        ) {
            self.domainSid = domainSid
            self.dateUpdated = dateUpdated
            self.dateCreated = dateCreated
            self.dateExpires = dateExpires
            self.domainName = domainName
            self.certificateSid = certificateSid
            self.url = url
            self.managed = managed
            self.requesting = requesting
        }
    }
}
