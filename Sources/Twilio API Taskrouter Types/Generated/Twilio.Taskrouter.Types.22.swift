public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Taskrouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceWorkflow: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var assignmentCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var configuration: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var documentContentType: String?
        public var fallbackAssignmentCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var friendlyName: String?
        public var sid: String?
        public var taskReservationTimeout: Int64?
        public var workspaceSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            accountSid: String? = nil,
            assignmentCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            configuration: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            documentContentType: String? = nil,
            fallbackAssignmentCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            friendlyName: String? = nil,
            sid: String? = nil,
            taskReservationTimeout: Int64? = nil,
            workspaceSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.accountSid = accountSid
            self.assignmentCallbackUrl = assignmentCallbackUrl
            self.configuration = configuration
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.documentContentType = documentContentType
            self.fallbackAssignmentCallbackUrl = fallbackAssignmentCallbackUrl
            self.friendlyName = friendlyName
            self.sid = sid
            self.taskReservationTimeout = taskReservationTimeout
            self.workspaceSid = workspaceSid
            self.url = url
            self.links = links
        }
    }
}
