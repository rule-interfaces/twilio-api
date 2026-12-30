public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceParticipantConversation: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var chatServiceSid: String?
        public var participantSid: String?
        public var participantUserSid: String?
        public var participantIdentity: String?
        public var participantMessagingBinding: JSON?
        public var conversationSid: String?
        public var conversationUniqueName: String?
        public var conversationFriendlyName: String?
        public var conversationAttributes: String?
        public var conversationDateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var conversationDateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var conversationCreatedBy: String?
        public var conversationState: Twilio.Conversations.V1ServiceParticipantConversation.ConversationState?
        public var conversationTimers: JSON?
        public var links: JSON?

        public init(
            accountSid: String? = nil,
            chatServiceSid: String? = nil,
            participantSid: String? = nil,
            participantUserSid: String? = nil,
            participantIdentity: String? = nil,
            participantMessagingBinding: JSON? = nil,
            conversationSid: String? = nil,
            conversationUniqueName: String? = nil,
            conversationFriendlyName: String? = nil,
            conversationAttributes: String? = nil,
            conversationDateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            conversationDateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            conversationCreatedBy: String? = nil,
            conversationState: Twilio.Conversations.V1ServiceParticipantConversation.ConversationState? = nil,
            conversationTimers: JSON? = nil,
            links: JSON? = nil
        ) {
            self.accountSid = accountSid
            self.chatServiceSid = chatServiceSid
            self.participantSid = participantSid
            self.participantUserSid = participantUserSid
            self.participantIdentity = participantIdentity
            self.participantMessagingBinding = participantMessagingBinding
            self.conversationSid = conversationSid
            self.conversationUniqueName = conversationUniqueName
            self.conversationFriendlyName = conversationFriendlyName
            self.conversationAttributes = conversationAttributes
            self.conversationDateCreated = conversationDateCreated
            self.conversationDateUpdated = conversationDateUpdated
            self.conversationCreatedBy = conversationCreatedBy
            self.conversationState = conversationState
            self.conversationTimers = conversationTimers
            self.links = links
        }
    }
}

extension Twilio.Conversations.V1ServiceParticipantConversation.ConversationState {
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

extension Twilio.Conversations.V1ServiceParticipantConversation {
    public enum ConversationState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inactive
        case active
        case closed
        case other(String)
    }
}
