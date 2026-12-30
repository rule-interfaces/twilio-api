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
    public struct Questionnaires: Questionnaires.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Request.ListQuery
            ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Reply.List
            func create(_ request: TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Request.Create) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsQuestionnaires
            func get(questionnaireSid: String) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsQuestionnaires
            func update(
                questionnaireSid: String,
                _ request: TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Request.Update
            ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsQuestionnaires
            func delete(questionnaireSid: String) async throws(Twilio.Flex.Failure)
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Insights/QualityManagement/Questionnaires"
        HTTP.Query.form(TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Request.ListQuery.self)
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Insights/QualityManagement/Questionnaires"
        HTTP.Body.form(TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Request.Create.self)
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Insights/QualityManagement/Questionnaires"
        \.questionnaireSid
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Insights/QualityManagement/Questionnaires"
        \.questionnaireSid
        HTTP.Body.form(TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Request.Update.self)
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Insights/QualityManagement/Questionnaires"
        \.questionnaireSid
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires {
    public enum Request {}
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("IncludeInactive")
        public var includeInactive: Bool?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(includeInactive: Bool? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.includeInactive = includeInactive
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Name")
        public var name: String
        @Named("Description")
        public var description: String?
        @Named("Active")
        public var active: Bool?
        @Named("QuestionSids")
        public var questionSids: [String]?

        public init(name: String, description: String? = nil, active: Bool? = nil, questionSids: [String]? = nil) {
            self.name = name
            self.description = description
            self.active = active
            self.questionSids = questionSids
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Active")
        public var active: Bool
        @Named("Name")
        public var name: String?
        @Named("Description")
        public var description: String?
        @Named("QuestionSids")
        public var questionSids: [String]?

        public init(active: Bool, name: String? = nil, description: String? = nil, questionSids: [String]? = nil) {
            self.active = active
            self.name = name
            self.description = description
            self.questionSids = questionSids
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires {
    public enum Reply {}
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var questionnaires: [Twilio.Flex.V1InsightsQuestionnaires]?
        public var meta: TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Reply.List.Meta?

        public init(questionnaires: [Twilio.Flex.V1InsightsQuestionnaires]? = nil, meta: TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Reply.List.Meta? = nil) {
            self.questionnaires = questionnaires
            self.meta = meta
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Reply.List {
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
