public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Taskrouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceRealTimeStatistics: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var activityStatistics: [JSON]?
        public var longestTaskWaitingAge: Int64?
        public var longestTaskWaitingSid: String?
        public var tasksByPriority: JSON?
        public var tasksByStatus: JSON?
        public var totalTasks: Int64?
        public var totalWorkers: Int64?
        public var workspaceSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            activityStatistics: [JSON]? = nil,
            longestTaskWaitingAge: Int64? = nil,
            longestTaskWaitingSid: String? = nil,
            tasksByPriority: JSON? = nil,
            tasksByStatus: JSON? = nil,
            totalTasks: Int64? = nil,
            totalWorkers: Int64? = nil,
            workspaceSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.activityStatistics = activityStatistics
            self.longestTaskWaitingAge = longestTaskWaitingAge
            self.longestTaskWaitingSid = longestTaskWaitingSid
            self.tasksByPriority = tasksByPriority
            self.tasksByStatus = tasksByStatus
            self.totalTasks = totalTasks
            self.totalWorkers = totalWorkers
            self.workspaceSid = workspaceSid
            self.url = url
        }
    }
}
