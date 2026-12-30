public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Flex_Types

extension TwilioFlexContracts.API.V1.Insights.QualityManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Questions: Questions.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Request.ListQuery
            ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Reply.List
            func create(_ request: TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Request.Create) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsQuestionnairesQuestion
            func update(
                questionSid: String,
                _ request: TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Request.Update
            ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsQuestionnairesQuestion
            func delete(questionSid: String) async throws(Twilio.Flex.Failure)
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Insights/QualityManagement/Questions"
        HTTP.Query.form(TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Request.ListQuery.self)
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Insights/QualityManagement/Questions"
        HTTP.Body.form(TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Request.Create.self)
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Insights/QualityManagement/Questions"
        \.questionSid
        HTTP.Body.form(TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Request.Update.self)
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Insights/QualityManagement/Questions"
        \.questionSid
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions {
    public enum Request {}
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("CategorySid")
        public var categorySid: [String]?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(categorySid: [String]? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.categorySid = categorySid
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("CategorySid")
        public var categorySid: String
        @Named("Question")
        public var question: String
        @Named("AnswerSetId")
        public var answerSetId: String
        @Named("AllowNa")
        public var allowNa: Bool
        @Named("Description")
        public var description: String?

        public init(categorySid: String, question: String, answerSetId: String, allowNa: Bool, description: String? = nil) {
            self.categorySid = categorySid
            self.question = question
            self.answerSetId = answerSetId
            self.allowNa = allowNa
            self.description = description
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("AllowNa")
        public var allowNa: Bool
        @Named("CategorySid")
        public var categorySid: String?
        @Named("Question")
        public var question: String?
        @Named("Description")
        public var description: String?
        @Named("AnswerSetId")
        public var answerSetId: String?

        public init(allowNa: Bool, categorySid: String? = nil, question: String? = nil, description: String? = nil, answerSetId: String? = nil) {
            self.allowNa = allowNa
            self.categorySid = categorySid
            self.question = question
            self.description = description
            self.answerSetId = answerSetId
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions {
    public enum Reply {}
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var questions: [Twilio.Flex.V1InsightsQuestionnairesQuestion]?
        public var meta: TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Reply.List.Meta?

        public init(questions: [Twilio.Flex.V1InsightsQuestionnairesQuestion]? = nil, meta: TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Reply.List.Meta? = nil) {
            self.questions = questions
            self.meta = meta
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var key: String?
        public var nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var pageSize: Int64?
        public var previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            key: String? = nil,
            nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.firstPageUrl = firstPageUrl
            self.key = key
            self.nextPageUrl = nextPageUrl
            self.page = page
            self.pageSize = pageSize
            self.previousPageUrl = previousPageUrl
            self.url = url
        }
    }
}
