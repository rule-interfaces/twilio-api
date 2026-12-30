public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Taskrouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceTaskQueueStatistics: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var cumulative: JSON?
        public var realtime: JSON?
        public var taskQueueSid: String?
        public var workspaceSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            cumulative: JSON? = nil,
            realtime: JSON? = nil,
            taskQueueSid: String? = nil,
            workspaceSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.cumulative = cumulative
            self.realtime = realtime
            self.taskQueueSid = taskQueueSid
            self.workspaceSid = workspaceSid
            self.url = url
        }
    }
}
