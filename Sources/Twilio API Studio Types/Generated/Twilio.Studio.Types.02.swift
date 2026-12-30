public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1FlowEngagementStepContext: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var context: JSON?
        public var engagementSid: String?
        public var flowSid: String?
        public var stepSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(accountSid: String? = nil, context: JSON? = nil, engagementSid: String? = nil, flowSid: String? = nil, stepSid: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.accountSid = accountSid
            self.context = context
            self.engagementSid = engagementSid
            self.flowSid = flowSid
            self.stepSid = stepSid
            self.url = url
        }
    }
}
