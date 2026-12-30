public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Taskrouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceTaskQueue: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var assignmentActivitySid: String?
        public var assignmentActivityName: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var friendlyName: String?
        public var maxReservedWorkers: Int64?
        public var reservationActivitySid: String?
        public var reservationActivityName: String?
        public var sid: String?
        public var targetWorkers: String?
        public var taskOrder: Twilio.Taskrouter.WorkspaceTaskQueue.TaskOrder?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var workspaceSid: String?
        public var links: JSON?

        public init(
            accountSid: String? = nil,
            assignmentActivitySid: String? = nil,
            assignmentActivityName: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            friendlyName: String? = nil,
            maxReservedWorkers: Int64? = nil,
            reservationActivitySid: String? = nil,
            reservationActivityName: String? = nil,
            sid: String? = nil,
            targetWorkers: String? = nil,
            taskOrder: Twilio.Taskrouter.WorkspaceTaskQueue.TaskOrder? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            workspaceSid: String? = nil,
            links: JSON? = nil
        ) {
            self.accountSid = accountSid
            self.assignmentActivitySid = assignmentActivitySid
            self.assignmentActivityName = assignmentActivityName
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.friendlyName = friendlyName
            self.maxReservedWorkers = maxReservedWorkers
            self.reservationActivitySid = reservationActivitySid
            self.reservationActivityName = reservationActivityName
            self.sid = sid
            self.targetWorkers = targetWorkers
            self.taskOrder = taskOrder
            self.url = url
            self.workspaceSid = workspaceSid
            self.links = links
        }
    }
}

extension Twilio.Taskrouter.WorkspaceTaskQueue.TaskOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIFO": .fifo
            case "LIFO": .lifo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fifo: "FIFO"
        case .lifo: "LIFO"
        case .other(let value): value
        }
    }
}

extension Twilio.Taskrouter.WorkspaceTaskQueue {
    public enum TaskOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fifo
        case lifo
        case other(String)
    }
}
