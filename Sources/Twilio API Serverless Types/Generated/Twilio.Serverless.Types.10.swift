public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Serverless {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceFunctionVersionContent: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var functionSid: String?
        public var content: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(sid: String? = nil, accountSid: String? = nil, serviceSid: String? = nil, functionSid: String? = nil, content: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.functionSid = functionSid
            self.content = content
            self.url = url
        }
    }
}
