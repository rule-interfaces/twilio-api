public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2FlowExecutionContext: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var context: JSON?
        public var flowSid: String?
        public var executionSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(accountSid: String? = nil, context: JSON? = nil, flowSid: String? = nil, executionSid: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.accountSid = accountSid
            self.context = context
            self.flowSid = flowSid
            self.executionSid = executionSid
            self.url = url
        }
    }
}
