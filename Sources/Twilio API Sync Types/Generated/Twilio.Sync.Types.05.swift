public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Sync {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceSyncListItem: Hashable, Sendable, JSON.Coded {
        public var index: Int64?
        public var accountSid: String?
        public var serviceSid: String?
        public var listSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var revision: String?
        public var data: JSON?
        public var dateExpires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?

        public init(
            index: Int64? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            listSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            revision: String? = nil,
            data: JSON? = nil,
            dateExpires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil
        ) {
            self.index = index
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.listSid = listSid
            self.url = url
            self.revision = revision
            self.data = data
            self.dateExpires = dateExpires
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.createdBy = createdBy
        }
    }
}
