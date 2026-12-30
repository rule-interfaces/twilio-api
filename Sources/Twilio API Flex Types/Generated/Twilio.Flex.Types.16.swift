public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1InsightsQuestionnairesQuestion: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var questionSid: String?
        public var question: String?
        public var description: String?
        public var category: JSON?
        public var answerSetId: String?
        public var allowNa: Bool?
        public var usage: Int64?
        public var answerSet: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            questionSid: String? = nil,
            question: String? = nil,
            description: String? = nil,
            category: JSON? = nil,
            answerSetId: String? = nil,
            allowNa: Bool? = nil,
            usage: Int64? = nil,
            answerSet: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.questionSid = questionSid
            self.question = question
            self.description = description
            self.category = category
            self.answerSetId = answerSetId
            self.allowNa = allowNa
            self.usage = usage
            self.answerSet = answerSet
            self.url = url
        }
    }
}
