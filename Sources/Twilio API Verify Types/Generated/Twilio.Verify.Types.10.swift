public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Verify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAitProtection: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var serviceSid: String?
        public var channel: String?
        public var enabled: Bool?
        public var mode: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(accountSid: String? = nil, serviceSid: String? = nil, channel: String? = nil, enabled: Bool? = nil, mode: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.channel = channel
            self.enabled = enabled
            self.mode = mode
            self.url = url
        }
    }
}
