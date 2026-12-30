public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceConfiguration: Hashable, Sendable, JSON.Coded {
        public var chatServiceSid: String?
        public var defaultConversationCreatorRoleSid: String?
        public var defaultConversationRoleSid: String?
        public var defaultChatServiceRoleSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?
        public var reachabilityEnabled: Bool?

        public init(
            chatServiceSid: String? = nil,
            defaultConversationCreatorRoleSid: String? = nil,
            defaultConversationRoleSid: String? = nil,
            defaultChatServiceRoleSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil,
            reachabilityEnabled: Bool? = nil
        ) {
            self.chatServiceSid = chatServiceSid
            self.defaultConversationCreatorRoleSid = defaultConversationCreatorRoleSid
            self.defaultConversationRoleSid = defaultConversationRoleSid
            self.defaultChatServiceRoleSid = defaultChatServiceRoleSid
            self.url = url
            self.links = links
            self.reachabilityEnabled = reachabilityEnabled
        }
    }
}
