public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceConversationScopedWebhook: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var chatServiceSid: String?
        public var conversationSid: String?
        public var target: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var configuration: JSON?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            chatServiceSid: String? = nil,
            conversationSid: String? = nil,
            target: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            configuration: JSON? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.chatServiceSid = chatServiceSid
            self.conversationSid = conversationSid
            self.target = target
            self.url = url
            self.configuration = configuration
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
        }
    }
}
