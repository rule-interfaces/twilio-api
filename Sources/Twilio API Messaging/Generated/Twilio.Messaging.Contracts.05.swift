public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ShortCodes: ShortCodes.Interface, Sendable {
        public protocol Interface {
            func list(
                serviceSid: String,
                _ query: TwilioMessagingContracts.API.V1.Services.ShortCodes.Request.ListQuery
            ) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.Services.ShortCodes.Reply.List
            func create(
                serviceSid: String,
                _ request: TwilioMessagingContracts.API.V1.Services.ShortCodes.Request.Create
            ) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Messaging.V1ServiceShortCode>
            func get(serviceSid: String, sid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceShortCode
            func delete(serviceSid: String, sid: String) async throws(Twilio.Messaging.Failure)
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.ShortCodes: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.Services.ShortCodes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "ShortCodes"
        HTTP.Query.form(TwilioMessagingContracts.API.V1.Services.ShortCodes.Request.ListQuery.self)
    }
}

extension TwilioMessagingContracts.API.V1.Services.ShortCodes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "ShortCodes"
        HTTP.Body.form(TwilioMessagingContracts.API.V1.Services.ShortCodes.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Twilio.Messaging.V1ServiceShortCode.Codec>>, Twilio.Messaging.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Twilio.Messaging.V1ServiceShortCode.coder)), or: Twilio.Messaging.Failure.refusal)
    }
}

extension TwilioMessagingContracts.API.V1.Services.ShortCodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "ShortCodes"
        \.sid
    }
}

extension TwilioMessagingContracts.API.V1.Services.ShortCodes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "ShortCodes"
        \.sid
    }
}

extension TwilioMessagingContracts.API.V1.Services.ShortCodes {
    public enum Request {}
}

extension TwilioMessagingContracts.API.V1.Services.ShortCodes.Request {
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

extension TwilioMessagingContracts.API.V1.Services.ShortCodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("ShortCodeSid")
        public var shortCodeSid: String

        public init(shortCodeSid: String) {
            self.shortCodeSid = shortCodeSid
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.ShortCodes {
    public enum Reply {}
}

extension TwilioMessagingContracts.API.V1.Services.ShortCodes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var shortCodes: [Twilio.Messaging.V1ServiceShortCode]?
        public var meta: TwilioMessagingContracts.API.V1.Services.ShortCodes.Reply.List.Meta?

        public init(shortCodes: [Twilio.Messaging.V1ServiceShortCode]? = nil, meta: TwilioMessagingContracts.API.V1.Services.ShortCodes.Reply.List.Meta? = nil) {
            self.shortCodes = shortCodes
            self.meta = meta
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.ShortCodes.Reply.List {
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
