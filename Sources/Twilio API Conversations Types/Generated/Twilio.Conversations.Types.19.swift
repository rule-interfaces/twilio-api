public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceConversationParticipant: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var chatServiceSid: String?
        public var conversationSid: String?
        public var sid: String?
        public var identity: String?
        public var attributes: String?
        public var messagingBinding: JSON?
        public var roleSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var lastReadMessageIndex: Int64?
        public var lastReadTimestamp: String?

        public init(
            accountSid: String? = nil,
            chatServiceSid: String? = nil,
            conversationSid: String? = nil,
            sid: String? = nil,
            identity: String? = nil,
            attributes: String? = nil,
            messagingBinding: JSON? = nil,
            roleSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            lastReadMessageIndex: Int64? = nil,
            lastReadTimestamp: String? = nil
        ) {
            self.accountSid = accountSid
            self.chatServiceSid = chatServiceSid
            self.conversationSid = conversationSid
            self.sid = sid
            self.identity = identity
            self.attributes = attributes
            self.messagingBinding = messagingBinding
            self.roleSid = roleSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.lastReadMessageIndex = lastReadMessageIndex
            self.lastReadTimestamp = lastReadTimestamp
        }
    }
}
