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

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.Request.ListQuery
            ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.Reply.List
            func create(
                _ request: TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.Request.Create
            ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsAssessmentsComment
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Insights/QualityManagement/Assessments/Comments"
        HTTP.Query.form(TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.Request.ListQuery.self)
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Insights/QualityManagement/Assessments/Comments"
        HTTP.Body.form(TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.Request.Create.self)
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments {
    public enum Request {}
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("SegmentId")
        public var segmentId: String?
        @Named("AgentId")
        public var agentId: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(segmentId: String? = nil, agentId: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.segmentId = segmentId
            self.agentId = agentId
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("CategoryId")
        public var categoryId: String
        @Named("CategoryName")
        public var categoryName: String
        @Named("Comment")
        public var comment: String
        @Named("SegmentId")
        public var segmentId: String
        @Named("AgentId")
        public var agentId: String
        @Named("Offset")
        public var offset: Double

        public init(categoryId: String, categoryName: String, comment: String, segmentId: String, agentId: String, offset: Double) {
            self.categoryId = categoryId
            self.categoryName = categoryName
            self.comment = comment
            self.segmentId = segmentId
            self.agentId = agentId
            self.offset = offset
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments {
    public enum Reply {}
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var comments: [Twilio.Flex.V1InsightsAssessmentsComment]?
        public var meta: TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.Reply.List.Meta?

        public init(comments: [Twilio.Flex.V1InsightsAssessmentsComment]? = nil, meta: TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.Reply.List.Meta? = nil) {
            self.comments = comments
            self.meta = meta
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments.Comments.Reply.List {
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
