public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Taskrouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workspace: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var defaultActivityName: String?
        public var defaultActivitySid: String?
        public var eventCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var eventsFilter: String?
        public var friendlyName: String?
        public var multiTaskEnabled: Bool?
        public var sid: String?
        public var timeoutActivityName: String?
        public var timeoutActivitySid: String?
        public var prioritizeQueueOrder: Twilio.Taskrouter.Workspace.PrioritizeQueueOrder?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            accountSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            defaultActivityName: String? = nil,
            defaultActivitySid: String? = nil,
            eventCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            eventsFilter: String? = nil,
            friendlyName: String? = nil,
            multiTaskEnabled: Bool? = nil,
            sid: String? = nil,
            timeoutActivityName: String? = nil,
            timeoutActivitySid: String? = nil,
            prioritizeQueueOrder: Twilio.Taskrouter.Workspace.PrioritizeQueueOrder? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.accountSid = accountSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.defaultActivityName = defaultActivityName
            self.defaultActivitySid = defaultActivitySid
            self.eventCallbackUrl = eventCallbackUrl
            self.eventsFilter = eventsFilter
            self.friendlyName = friendlyName
            self.multiTaskEnabled = multiTaskEnabled
            self.sid = sid
            self.timeoutActivityName = timeoutActivityName
            self.timeoutActivitySid = timeoutActivitySid
            self.prioritizeQueueOrder = prioritizeQueueOrder
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Taskrouter.Workspace.PrioritizeQueueOrder {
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

extension Twilio.Taskrouter.Workspace {
    public enum PrioritizeQueueOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fifo
        case lifo
        case other(String)
    }
}
