public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Sync {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDocument: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var uniqueName: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?
        public var revision: String?
        public var data: JSON?
        public var dateExpires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?

        public init(
            sid: String? = nil,
            uniqueName: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil,
            revision: String? = nil,
            data: JSON? = nil,
            dateExpires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil
        ) {
            self.sid = sid
            self.uniqueName = uniqueName
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.url = url
            self.links = links
            self.revision = revision
            self.data = data
            self.dateExpires = dateExpires
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.createdBy = createdBy
        }
    }
}
