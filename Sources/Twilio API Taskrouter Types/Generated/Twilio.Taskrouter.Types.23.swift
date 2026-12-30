public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Taskrouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceCumulativeStatistics: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var avgTaskAcceptanceTime: Int64?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var reservationsCreated: Int64?
        public var reservationsAccepted: Int64?
        public var reservationsRejected: Int64?
        public var reservationsTimedOut: Int64?
        public var reservationsCanceled: Int64?
        public var reservationsRescinded: Int64?
        public var splitByWaitTime: JSON?
        public var waitDurationUntilAccepted: JSON?
        public var waitDurationUntilCanceled: JSON?
        public var tasksCanceled: Int64?
        public var tasksCompleted: Int64?
        public var tasksCreated: Int64?
        public var tasksDeleted: Int64?
        public var tasksMoved: Int64?
        public var tasksTimedOutInWorkflow: Int64?
        public var workspaceSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            avgTaskAcceptanceTime: Int64? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reservationsCreated: Int64? = nil,
            reservationsAccepted: Int64? = nil,
            reservationsRejected: Int64? = nil,
            reservationsTimedOut: Int64? = nil,
            reservationsCanceled: Int64? = nil,
            reservationsRescinded: Int64? = nil,
            splitByWaitTime: JSON? = nil,
            waitDurationUntilAccepted: JSON? = nil,
            waitDurationUntilCanceled: JSON? = nil,
            tasksCanceled: Int64? = nil,
            tasksCompleted: Int64? = nil,
            tasksCreated: Int64? = nil,
            tasksDeleted: Int64? = nil,
            tasksMoved: Int64? = nil,
            tasksTimedOutInWorkflow: Int64? = nil,
            workspaceSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.avgTaskAcceptanceTime = avgTaskAcceptanceTime
            self.startTime = startTime
            self.endTime = endTime
            self.reservationsCreated = reservationsCreated
            self.reservationsAccepted = reservationsAccepted
            self.reservationsRejected = reservationsRejected
            self.reservationsTimedOut = reservationsTimedOut
            self.reservationsCanceled = reservationsCanceled
            self.reservationsRescinded = reservationsRescinded
            self.splitByWaitTime = splitByWaitTime
            self.waitDurationUntilAccepted = waitDurationUntilAccepted
            self.waitDurationUntilCanceled = waitDurationUntilCanceled
            self.tasksCanceled = tasksCanceled
            self.tasksCompleted = tasksCompleted
            self.tasksCreated = tasksCreated
            self.tasksDeleted = tasksDeleted
            self.tasksMoved = tasksMoved
            self.tasksTimedOutInWorkflow = tasksTimedOutInWorkflow
            self.workspaceSid = workspaceSid
            self.url = url
        }
    }
}
