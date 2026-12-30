public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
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
    public struct Assessments: Assessments.Interface, Sendable {
        public protocol Interface {
            var comments: TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments { get }
            func list(
                _ query: TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Request.ListQuery
            ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Reply.List
            func create(_ request: TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Request.Create) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsAssessments
            func update(
                assessmentSid: String,
                _ request: TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Request.Update
            ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsAssessments
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Insights/QualityManagement/Assessments"
        HTTP.Query.form(TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Request.ListQuery.self)
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Insights/QualityManagement/Assessments"
        HTTP.Body.form(TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Request.Create.self)
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v1/Insights/QualityManagement/Assessments/Comments")
        "v1/Insights/QualityManagement/Assessments"
        \.assessmentSid
        HTTP.Body.form(TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Request.Update.self)
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments {
    public enum Request {}
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("SegmentId")
        public var segmentId: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(segmentId: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.segmentId = segmentId
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("CategorySid")
        public var categorySid: String
        @Named("CategoryName")
        public var categoryName: String
        @Named("SegmentId")
        public var segmentId: String
        @Named("AgentId")
        public var agentId: String
        @Named("Offset")
        public var offset: Double
        @Named("MetricId")
        public var metricId: String
        @Named("MetricName")
        public var metricName: String
        @Named("AnswerText")
        public var answerText: String
        @Named("AnswerId")
        public var answerId: String
        @Named("QuestionnaireSid")
        public var questionnaireSid: String

        public init(
            categorySid: String,
            categoryName: String,
            segmentId: String,
            agentId: String,
            offset: Double,
            metricId: String,
            metricName: String,
            answerText: String,
            answerId: String,
            questionnaireSid: String
        ) {
            self.categorySid = categorySid
            self.categoryName = categoryName
            self.segmentId = segmentId
            self.agentId = agentId
            self.offset = offset
            self.metricId = metricId
            self.metricName = metricName
            self.answerText = answerText
            self.answerId = answerId
            self.questionnaireSid = questionnaireSid
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Offset")
        public var offset: Double
        @Named("AnswerText")
        public var answerText: String
        @Named("AnswerId")
        public var answerId: String

        public init(offset: Double, answerText: String, answerId: String) {
            self.offset = offset
            self.answerText = answerText
            self.answerId = answerId
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments {
    public enum Reply {}
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var assessments: [Twilio.Flex.V1InsightsAssessments]?
        public var meta: TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Reply.List.Meta?

        public init(assessments: [Twilio.Flex.V1InsightsAssessments]? = nil, meta: TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Reply.List.Meta? = nil) {
            self.assessments = assessments
            self.meta = meta
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Reply.List {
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
