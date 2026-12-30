public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceConversationWithParticipants: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var chatServiceSid: String?
        public var messagingServiceSid: String?
        public var sid: String?
        public var friendlyName: String?
        public var uniqueName: String?
        public var attributes: String?
        public var state: Twilio.Conversations.V1ServiceConversationWithParticipants.State?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timers: JSON?
        public var links: JSON?
        public var bindings: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            chatServiceSid: String? = nil,
            messagingServiceSid: String? = nil,
            sid: String? = nil,
            friendlyName: String? = nil,
            uniqueName: String? = nil,
            attributes: String? = nil,
            state: Twilio.Conversations.V1ServiceConversationWithParticipants.State? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timers: JSON? = nil,
            links: JSON? = nil,
            bindings: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.chatServiceSid = chatServiceSid
            self.messagingServiceSid = messagingServiceSid
            self.sid = sid
            self.friendlyName = friendlyName
            self.uniqueName = uniqueName
            self.attributes = attributes
            self.state = state
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.timers = timers
            self.links = links
            self.bindings = bindings
            self.url = url
        }
    }
}

extension Twilio.Conversations.V1ServiceConversationWithParticipants.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "inactive": .inactive
            case "active": .active
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .inactive: "inactive"
        case .active: "active"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension Twilio.Conversations.V1ServiceConversationWithParticipants {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case inactive
        case active
        case closed
        case other(String)
    }
}
