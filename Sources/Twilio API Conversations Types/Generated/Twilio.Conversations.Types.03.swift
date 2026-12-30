public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1Configuration: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var defaultChatServiceSid: String?
        public var defaultMessagingServiceSid: String?
        public var defaultInactiveTimer: String?
        public var defaultClosedTimer: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            accountSid: String? = nil,
            defaultChatServiceSid: String? = nil,
            defaultMessagingServiceSid: String? = nil,
            defaultInactiveTimer: String? = nil,
            defaultClosedTimer: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.accountSid = accountSid
            self.defaultChatServiceSid = defaultChatServiceSid
            self.defaultMessagingServiceSid = defaultMessagingServiceSid
            self.defaultInactiveTimer = defaultInactiveTimer
            self.defaultClosedTimer = defaultClosedTimer
            self.url = url
            self.links = links
        }
    }
}
