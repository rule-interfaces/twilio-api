public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceConfigurationServiceNotification: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var chatServiceSid: String?
        public var newMessage: JSON?
        public var addedToConversation: JSON?
        public var removedFromConversation: JSON?
        public var logEnabled: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            chatServiceSid: String? = nil,
            newMessage: JSON? = nil,
            addedToConversation: JSON? = nil,
            removedFromConversation: JSON? = nil,
            logEnabled: Bool? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.chatServiceSid = chatServiceSid
            self.newMessage = newMessage
            self.addedToConversation = addedToConversation
            self.removedFromConversation = removedFromConversation
            self.logEnabled = logEnabled
            self.url = url
        }
    }
}
