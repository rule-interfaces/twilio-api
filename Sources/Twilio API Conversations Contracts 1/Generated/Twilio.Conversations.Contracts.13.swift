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
public import Twilio_API_Conversations_Types

extension TwilioConversationsContracts1.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bindings: Bindings.Interface, Sendable {
        public protocol Interface {
            func get(chatServiceSid: String, sid: String) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceBinding
            func delete(chatServiceSid: String, sid: String) async throws(Twilio.Conversations.Failure)
            func list(
                chatServiceSid: String,
                _ query: TwilioConversationsContracts1.V1.Services.Bindings.Request.ListQuery
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.Bindings.Reply.List
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Bindings: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.Services.Bindings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Bindings"
        \.sid
    }
}

extension TwilioConversationsContracts1.V1.Services.Bindings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.chatServiceSid
        "Bindings"
        \.sid
    }
}

extension TwilioConversationsContracts1.V1.Services.Bindings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Bindings"
        HTTP.Query.form(TwilioConversationsContracts1.V1.Services.Bindings.Request.ListQuery.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Bindings {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.Services.Bindings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("BindingType")
        public var bindingType: [TwilioConversationsContracts1.V1.Services.Bindings.Request.ListQuery.BindingType]?
        @Named("Identity")
        public var identity: [String]?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            bindingType: [TwilioConversationsContracts1.V1.Services.Bindings.Request.ListQuery.BindingType]? = nil,
            identity: [String]? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.bindingType = bindingType
            self.identity = identity
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Bindings {
    public enum Reply {}
}

extension TwilioConversationsContracts1.V1.Services.Bindings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var bindings: [Twilio.Conversations.V1ServiceBinding]?
        public var meta: TwilioConversationsContracts1.V1.Services.Bindings.Reply.List.Meta?

        public init(bindings: [Twilio.Conversations.V1ServiceBinding]? = nil, meta: TwilioConversationsContracts1.V1.Services.Bindings.Reply.List.Meta? = nil) {
            self.bindings = bindings
            self.meta = meta
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Bindings.Request.ListQuery.BindingType {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Bindings.Request.ListQuery {
    public enum BindingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case apn
        case gcm
        case fcm
        case twilsock
    }
}

extension TwilioConversationsContracts1.V1.Services.Bindings.Reply.List {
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
