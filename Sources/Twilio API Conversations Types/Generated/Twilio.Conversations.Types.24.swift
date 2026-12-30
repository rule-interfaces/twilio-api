public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceUserConversation: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var chatServiceSid: String?
        public var conversationSid: String?
        public var unreadMessagesCount: Int64?
        public var lastReadMessageIndex: Int64?
        public var participantSid: String?
        public var userSid: String?
        public var friendlyName: String?
        public var conversationState: Twilio.Conversations.V1ServiceUserConversation.ConversationState?
        public var timers: JSON?
        public var attributes: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var notificationLevel: Twilio.Conversations.V1ServiceUserConversation.NotificationLevel?
        public var uniqueName: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            accountSid: String? = nil,
            chatServiceSid: String? = nil,
            conversationSid: String? = nil,
            unreadMessagesCount: Int64? = nil,
            lastReadMessageIndex: Int64? = nil,
            participantSid: String? = nil,
            userSid: String? = nil,
            friendlyName: String? = nil,
            conversationState: Twilio.Conversations.V1ServiceUserConversation.ConversationState? = nil,
            timers: JSON? = nil,
            attributes: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            notificationLevel: Twilio.Conversations.V1ServiceUserConversation.NotificationLevel? = nil,
            uniqueName: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.accountSid = accountSid
            self.chatServiceSid = chatServiceSid
            self.conversationSid = conversationSid
            self.unreadMessagesCount = unreadMessagesCount
            self.lastReadMessageIndex = lastReadMessageIndex
            self.participantSid = participantSid
            self.userSid = userSid
            self.friendlyName = friendlyName
            self.conversationState = conversationState
            self.timers = timers
            self.attributes = attributes
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.createdBy = createdBy
            self.notificationLevel = notificationLevel
            self.uniqueName = uniqueName
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Conversations.V1ServiceUserConversation.ConversationState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inactive": .inactive
            case "active": .active
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inactive: "inactive"
        case .active: "active"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension Twilio.Conversations.V1ServiceUserConversation.NotificationLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "muted": .muted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .muted: "muted"
        case .other(let value): value
        }
    }
}

extension Twilio.Conversations.V1ServiceUserConversation {
    public enum ConversationState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inactive
        case active
        case closed
        case other(String)
    }
}

extension Twilio.Conversations.V1ServiceUserConversation {
    public enum NotificationLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case muted
        case other(String)
    }
}
