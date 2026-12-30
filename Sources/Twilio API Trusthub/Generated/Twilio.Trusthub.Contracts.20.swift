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
    public struct SupportingDocuments: SupportingDocuments.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioTrusthubContracts.API.V1.SupportingDocuments.Request.ListQuery
            ) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.SupportingDocuments.Reply.List
            func create(_ request: TwilioTrusthubContracts.API.V1.SupportingDocuments.Request.Create) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.SupportingDocument
            func get(sid: String) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.SupportingDocument
            func update(sid: String, _ request: TwilioTrusthubContracts.API.V1.SupportingDocuments.Request.Update) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.SupportingDocument
            func delete(sid: String) async throws(Twilio.Trusthub.Failure)
        }
    }
}

extension TwilioTrusthubContracts.API.V1.SupportingDocuments: HTTP.Interface {}

extension TwilioTrusthubContracts.API.V1.SupportingDocuments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/SupportingDocuments"
        HTTP.Query.form(TwilioTrusthubContracts.API.V1.SupportingDocuments.Request.ListQuery.self)
    }
}

extension TwilioTrusthubContracts.API.V1.SupportingDocuments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/SupportingDocuments"
        HTTP.Body.form(TwilioTrusthubContracts.API.V1.SupportingDocuments.Request.Create.self)
    }
}

extension TwilioTrusthubContracts.API.V1.SupportingDocuments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/SupportingDocuments"
        \.sid
    }
}

extension TwilioTrusthubContracts.API.V1.SupportingDocuments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/SupportingDocuments"
        \.sid
        HTTP.Body.form(TwilioTrusthubContracts.API.V1.SupportingDocuments.Request.Update.self)
    }
}

extension TwilioTrusthubContracts.API.V1.SupportingDocuments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/SupportingDocuments"
        \.sid
    }
}

extension TwilioTrusthubContracts.API.V1.SupportingDocuments {
    public enum Request {}
}

extension TwilioTrusthubContracts.API.V1.SupportingDocuments.Request {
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

extension TwilioTrusthubContracts.API.V1.SupportingDocuments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("Type")
        public var type: String
        @Named("Attributes")
        public var attributes: [String: String]?

        public init(friendlyName: String, type: String, attributes: [String: String]? = nil) {
            self.friendlyName = friendlyName
            self.type = type
            self.attributes = attributes
        }
    }
}

extension TwilioTrusthubContracts.API.V1.SupportingDocuments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Attributes")
        public var attributes: [String: String]?

        public init(friendlyName: String? = nil, attributes: [String: String]? = nil) {
            self.friendlyName = friendlyName
            self.attributes = attributes
        }
    }
}

extension TwilioTrusthubContracts.API.V1.SupportingDocuments {
    public enum Reply {}
}

extension TwilioTrusthubContracts.API.V1.SupportingDocuments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var results: [Twilio.Trusthub.SupportingDocument]?
        public var meta: TwilioTrusthubContracts.API.V1.SupportingDocuments.Reply.List.Meta?

        public init(results: [Twilio.Trusthub.SupportingDocument]? = nil, meta: TwilioTrusthubContracts.API.V1.SupportingDocuments.Reply.List.Meta? = nil) {
            self.results = results
            self.meta = meta
        }
    }
}

extension TwilioTrusthubContracts.API.V1.SupportingDocuments.Reply.List {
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
