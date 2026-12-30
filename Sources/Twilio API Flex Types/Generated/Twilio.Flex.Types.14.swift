public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1InsightsQuestionnaires: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var questionnaireSid: String?
        public var name: String?
        public var description: String?
        public var active: Bool?
        public var questions: [JSON]?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            questionnaireSid: String? = nil,
            name: String? = nil,
            description: String? = nil,
            active: Bool? = nil,
            questions: [JSON]? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.questionnaireSid = questionnaireSid
            self.name = name
            self.description = description
            self.active = active
            self.questions = questions
            self.url = url
        }
    }
}
