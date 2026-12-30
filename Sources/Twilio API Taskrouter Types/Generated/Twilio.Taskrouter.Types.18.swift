public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Taskrouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceWorker: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var activityName: String?
        public var activitySid: String?
        public var attributes: String?
        public var available: Bool?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateStatusChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var friendlyName: String?
        public var sid: String?
        public var workspaceSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            accountSid: String? = nil,
            activityName: String? = nil,
            activitySid: String? = nil,
            attributes: String? = nil,
            available: Bool? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateStatusChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            friendlyName: String? = nil,
            sid: String? = nil,
            workspaceSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.accountSid = accountSid
            self.activityName = activityName
            self.activitySid = activitySid
            self.attributes = attributes
            self.available = available
            self.dateCreated = dateCreated
            self.dateStatusChanged = dateStatusChanged
            self.dateUpdated = dateUpdated
            self.friendlyName = friendlyName
            self.sid = sid
            self.workspaceSid = workspaceSid
            self.url = url
            self.links = links
        }
    }
}
