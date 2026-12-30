public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1InsightsQuestionnairesCategory: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var categorySid: String?
        public var name: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(accountSid: String? = nil, categorySid: String? = nil, name: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.accountSid = accountSid
            self.categorySid = categorySid
            self.name = name
            self.url = url
        }
    }
}
