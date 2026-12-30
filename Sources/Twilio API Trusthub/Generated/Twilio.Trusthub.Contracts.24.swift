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
public import Twilio_API_Trusthub_Types

extension TwilioTrusthubContracts.API.V1.TrustProducts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluations: Evaluations.Interface, Sendable {
        public protocol Interface {
            func list(
                trustProductSid: String,
                _ query: TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Request.ListQuery
            ) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Reply.List
            func create(
                trustProductSid: String,
                _ request: TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Request.Create
            ) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.TrustProductEvaluation
            func get(trustProductSid: String, sid: String) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.TrustProductEvaluation
        }
    }
}

extension TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations: HTTP.Interface {}

extension TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/TrustProducts"
        \.trustProductSid
        "Evaluations"
        HTTP.Query.form(TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Request.ListQuery.self)
    }
}

extension TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/TrustProducts"
        \.trustProductSid
        "Evaluations"
        HTTP.Body.form(TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Request.Create.self)
    }
}

extension TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/TrustProducts"
        \.trustProductSid
        "Evaluations"
        \.sid
    }
}

extension TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations {
    public enum Request {}
}

extension TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("PolicySid")
        public var policySid: String

        public init(policySid: String) {
            self.policySid = policySid
        }
    }
}

extension TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations {
    public enum Reply {}
}

extension TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var results: [Twilio.Trusthub.TrustProductEvaluation]?
        public var meta: TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Reply.List.Meta?

        public init(results: [Twilio.Trusthub.TrustProductEvaluation]? = nil, meta: TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Reply.List.Meta? = nil) {
            self.results = results
            self.meta = meta
        }
    }
}

extension TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Reply.List {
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
