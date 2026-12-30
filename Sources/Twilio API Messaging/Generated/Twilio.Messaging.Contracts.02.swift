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
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DestinationAlphaSenders: DestinationAlphaSenders.Interface, Sendable {
        public protocol Interface {
            func list(
                serviceSid: String,
                _ query: TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Request.ListQuery
            ) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Reply.List
            func create(
                serviceSid: String,
                _ request: TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Request.Create
            ) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceDestinationAlphaSender
            func get(serviceSid: String, sid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceDestinationAlphaSender
            func delete(serviceSid: String, sid: String) async throws(Twilio.Messaging.Failure)
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "DestinationAlphaSenders"
        HTTP.Query.form(TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Request.ListQuery.self)
    }
}

extension TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "DestinationAlphaSenders"
        HTTP.Body.form(TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Request.Create.self)
    }
}

extension TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "DestinationAlphaSenders"
        \.sid
    }
}

extension TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "DestinationAlphaSenders"
        \.sid
    }
}

extension TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders {
    public enum Request {}
}

extension TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("IsoCountryCode")
        public var isoCountryCode: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(isoCountryCode: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.isoCountryCode = isoCountryCode
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("AlphaSender")
        public var alphaSender: String
        @Named("IsoCountryCode")
        public var isoCountryCode: String?

        public init(alphaSender: String, isoCountryCode: String? = nil) {
            self.alphaSender = alphaSender
            self.isoCountryCode = isoCountryCode
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders {
    public enum Reply {}
}

extension TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var alphaSenders: [Twilio.Messaging.V1ServiceDestinationAlphaSender]?
        public var meta: TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Reply.List.Meta?

        public init(alphaSenders: [Twilio.Messaging.V1ServiceDestinationAlphaSender]? = nil, meta: TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Reply.List.Meta? = nil) {
            self.alphaSenders = alphaSenders
            self.meta = meta
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders.Reply.List {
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
