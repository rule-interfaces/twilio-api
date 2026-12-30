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

extension TwilioTrusthubContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EndUserTypes: EndUserTypes.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioTrusthubContracts.API.V1.EndUserTypes.Request.ListQuery) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.EndUserTypes.Reply.List
            func get(sid: String) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.EndUserType
        }
    }
}

extension TwilioTrusthubContracts.API.V1.EndUserTypes: HTTP.Interface {}

extension TwilioTrusthubContracts.API.V1.EndUserTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/EndUserTypes"
        HTTP.Query.form(TwilioTrusthubContracts.API.V1.EndUserTypes.Request.ListQuery.self)
    }
}

extension TwilioTrusthubContracts.API.V1.EndUserTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/EndUserTypes"
        \.sid
    }
}

extension TwilioTrusthubContracts.API.V1.EndUserTypes {
    public enum Request {}
}

extension TwilioTrusthubContracts.API.V1.EndUserTypes.Request {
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

extension TwilioTrusthubContracts.API.V1.EndUserTypes {
    public enum Reply {}
}

extension TwilioTrusthubContracts.API.V1.EndUserTypes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var endUserTypes: [Twilio.Trusthub.EndUserType]?
        public var meta: TwilioTrusthubContracts.API.V1.EndUserTypes.Reply.List.Meta?

        public init(endUserTypes: [Twilio.Trusthub.EndUserType]? = nil, meta: TwilioTrusthubContracts.API.V1.EndUserTypes.Reply.List.Meta? = nil) {
            self.endUserTypes = endUserTypes
            self.meta = meta
        }
    }
}

extension TwilioTrusthubContracts.API.V1.EndUserTypes.Reply.List {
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
