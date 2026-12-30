public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Taskrouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceTask: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var age: Int64?
        public var assignmentStatus: Twilio.Taskrouter.WorkspaceTask.AssignmentStatus?
        public var attributes: String?
        public var addons: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var taskQueueEnteredDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var priority: Int64?
        public var reason: String?
        public var sid: String?
        public var taskQueueSid: String?
        public var taskQueueFriendlyName: String?
        public var taskChannelSid: String?
        public var taskChannelUniqueName: String?
        public var timeout: Int64?
        public var workflowSid: String?
        public var workflowFriendlyName: String?
        public var workspaceSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?
        public var virtualStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ignoreCapacity: Bool?
        public var routingTarget: String?

        public init(
            accountSid: String? = nil,
            age: Int64? = nil,
            assignmentStatus: Twilio.Taskrouter.WorkspaceTask.AssignmentStatus? = nil,
            attributes: String? = nil,
            addons: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            taskQueueEnteredDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            priority: Int64? = nil,
            reason: String? = nil,
            sid: String? = nil,
            taskQueueSid: String? = nil,
            taskQueueFriendlyName: String? = nil,
            taskChannelSid: String? = nil,
            taskChannelUniqueName: String? = nil,
            timeout: Int64? = nil,
            workflowSid: String? = nil,
            workflowFriendlyName: String? = nil,
            workspaceSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil,
            virtualStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ignoreCapacity: Bool? = nil,
            routingTarget: String? = nil
        ) {
            self.accountSid = accountSid
            self.age = age
            self.assignmentStatus = assignmentStatus
            self.attributes = attributes
            self.addons = addons
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.taskQueueEnteredDate = taskQueueEnteredDate
            self.priority = priority
            self.reason = reason
            self.sid = sid
            self.taskQueueSid = taskQueueSid
            self.taskQueueFriendlyName = taskQueueFriendlyName
            self.taskChannelSid = taskChannelSid
            self.taskChannelUniqueName = taskChannelUniqueName
            self.timeout = timeout
            self.workflowSid = workflowSid
            self.workflowFriendlyName = workflowFriendlyName
            self.workspaceSid = workspaceSid
            self.url = url
            self.links = links
            self.virtualStartTime = virtualStartTime
            self.ignoreCapacity = ignoreCapacity
            self.routingTarget = routingTarget
        }
    }
}

extension Twilio.Taskrouter.WorkspaceTask.AssignmentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "reserved": .reserved
            case "assigned": .assigned
            case "canceled": .canceled
            case "completed": .completed
            case "wrapping": .wrapping
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .reserved: "reserved"
        case .assigned: "assigned"
        case .canceled: "canceled"
        case .completed: "completed"
        case .wrapping: "wrapping"
        case .other(let value): value
        }
    }
}

extension Twilio.Taskrouter.WorkspaceTask {
    public enum AssignmentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case reserved
        case assigned
        case canceled
        case completed
        case wrapping
        case other(String)
    }
}
