public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentApprovalFetch: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var whatsapp: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(sid: String? = nil, accountSid: String? = nil, whatsapp: JSON? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.sid = sid
            self.accountSid = accountSid
            self.whatsapp = whatsapp
            self.url = url
        }
    }
}
