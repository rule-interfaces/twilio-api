public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Taskrouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceTaskQueueBulkRealTimeStatistics: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var workspaceSid: String?
        public var taskQueueData: [JSON]?
        public var taskQueueResponseCount: Int64?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(accountSid: String? = nil, workspaceSid: String? = nil, taskQueueData: [JSON]? = nil, taskQueueResponseCount: Int64? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.accountSid = accountSid
            self.workspaceSid = workspaceSid
            self.taskQueueData = taskQueueData
            self.taskQueueResponseCount = taskQueueResponseCount
            self.url = url
        }
    }
}
