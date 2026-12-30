public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1AccountSettings: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var advancedFeatures: Bool?
        public var voiceTrace: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(accountSid: String? = nil, advancedFeatures: Bool? = nil, voiceTrace: Bool? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.accountSid = accountSid
            self.advancedFeatures = advancedFeatures
            self.voiceTrace = voiceTrace
            self.url = url
        }
    }
}
