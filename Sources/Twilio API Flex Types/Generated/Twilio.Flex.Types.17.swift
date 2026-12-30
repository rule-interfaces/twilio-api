public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1InsightsSettingsAnswersets: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var answerSets: JSON?
        public var answerSetCategories: JSON?
        public var notApplicable: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(accountSid: String? = nil, answerSets: JSON? = nil, answerSetCategories: JSON? = nil, notApplicable: JSON? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.accountSid = accountSid
            self.answerSets = answerSets
            self.answerSetCategories = answerSetCategories
            self.notApplicable = notApplicable
            self.url = url
        }
    }
}
