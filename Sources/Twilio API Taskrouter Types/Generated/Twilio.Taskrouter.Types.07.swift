public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Taskrouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceTaskQueueRealTimeStatistics: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var activityStatistics: [JSON]?
        public var longestTaskWaitingAge: Int64?
        public var longestTaskWaitingSid: String?
        public var longestRelativeTaskAgeInQueue: Int64?
        public var longestRelativeTaskSidInQueue: String?
        public var taskQueueSid: String?
        public var tasksByPriority: JSON?
        public var tasksByStatus: JSON?
        public var totalAvailableWorkers: Int64?
        public var totalEligibleWorkers: Int64?
        public var totalTasks: Int64?
        public var workspaceSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            activityStatistics: [JSON]? = nil,
            longestTaskWaitingAge: Int64? = nil,
            longestTaskWaitingSid: String? = nil,
            longestRelativeTaskAgeInQueue: Int64? = nil,
            longestRelativeTaskSidInQueue: String? = nil,
            taskQueueSid: String? = nil,
            tasksByPriority: JSON? = nil,
            tasksByStatus: JSON? = nil,
            totalAvailableWorkers: Int64? = nil,
            totalEligibleWorkers: Int64? = nil,
            totalTasks: Int64? = nil,
            workspaceSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.activityStatistics = activityStatistics
            self.longestTaskWaitingAge = longestTaskWaitingAge
            self.longestTaskWaitingSid = longestTaskWaitingSid
            self.longestRelativeTaskAgeInQueue = longestRelativeTaskAgeInQueue
            self.longestRelativeTaskSidInQueue = longestRelativeTaskSidInQueue
            self.taskQueueSid = taskQueueSid
            self.tasksByPriority = tasksByPriority
            self.tasksByStatus = tasksByStatus
            self.totalAvailableWorkers = totalAvailableWorkers
            self.totalEligibleWorkers = totalEligibleWorkers
            self.totalTasks = totalTasks
            self.workspaceSid = workspaceSid
            self.url = url
        }
    }
}
