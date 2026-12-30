public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Taskrouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceWorkerChannel: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var assignedTasks: Int64?
        public var available: Bool?
        public var availableCapacityPercentage: Int64?
        public var configuredCapacity: Int64?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sid: String?
        public var taskChannelSid: String?
        public var taskChannelUniqueName: String?
        public var workerSid: String?
        public var workspaceSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            assignedTasks: Int64? = nil,
            available: Bool? = nil,
            availableCapacityPercentage: Int64? = nil,
            configuredCapacity: Int64? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sid: String? = nil,
            taskChannelSid: String? = nil,
            taskChannelUniqueName: String? = nil,
            workerSid: String? = nil,
            workspaceSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.assignedTasks = assignedTasks
            self.available = available
            self.availableCapacityPercentage = availableCapacityPercentage
            self.configuredCapacity = configuredCapacity
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.sid = sid
            self.taskChannelSid = taskChannelSid
            self.taskChannelUniqueName = taskChannelUniqueName
            self.workerSid = workerSid
            self.workspaceSid = workspaceSid
            self.url = url
        }
    }
}
