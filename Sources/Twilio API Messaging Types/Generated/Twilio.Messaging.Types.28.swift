public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2DomainCertV4: Hashable, Sendable, JSON.Coded {
        public var domainSid: String?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateExpires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var domainName: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var certificateSid: String?
        public var managed: Bool?
        public var requesting: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var certInValidation: JSON?

        public init(
            domainSid: String? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateExpires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            domainName: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            certificateSid: String? = nil,
            managed: Bool? = nil,
            requesting: Bool? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            certInValidation: JSON? = nil
        ) {
            self.domainSid = domainSid
            self.dateUpdated = dateUpdated
            self.dateExpires = dateExpires
            self.dateCreated = dateCreated
            self.domainName = domainName
            self.certificateSid = certificateSid
            self.managed = managed
            self.requesting = requesting
            self.url = url
            self.certInValidation = certInValidation
        }
    }
}
