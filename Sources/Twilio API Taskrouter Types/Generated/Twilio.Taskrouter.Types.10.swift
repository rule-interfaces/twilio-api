public import JSON
public import JSON_Macros

extension Twilio.Taskrouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceTaskQueueTaskQueuesStatistics: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var cumulative: JSON?
        public var realtime: JSON?
        public var taskQueueSid: String?
        public var workspaceSid: String?

        public init(accountSid: String? = nil, cumulative: JSON? = nil, realtime: JSON? = nil, taskQueueSid: String? = nil, workspaceSid: String? = nil) {
            self.accountSid = accountSid
            self.cumulative = cumulative
            self.realtime = realtime
            self.taskQueueSid = taskQueueSid
            self.workspaceSid = workspaceSid
        }
    }
}
