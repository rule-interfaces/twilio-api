public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Serverless {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var uniqueName: String?
        public var includeCredentials: Bool?
        public var uiEditable: Bool?
        public var domainBase: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            uniqueName: String? = nil,
            includeCredentials: Bool? = nil,
            uiEditable: Bool? = nil,
            domainBase: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.uniqueName = uniqueName
            self.includeCredentials = includeCredentials
            self.uiEditable = uiEditable
            self.domainBase = domainBase
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.links = links
        }
    }
}
