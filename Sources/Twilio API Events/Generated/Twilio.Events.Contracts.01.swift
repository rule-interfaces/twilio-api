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
public import Twilio_API_Events_Types

extension TwilioEventsContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Types: Types.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioEventsContracts.API.V1.Types.Request.ListQuery) async throws(Twilio.Events.Failure) -> TwilioEventsContracts.API.V1.Types.Reply.List
            func get(type: String) async throws(Twilio.Events.Failure) -> Twilio.Events.EventType
        }
    }
}

extension TwilioEventsContracts.API.V1.Types: HTTP.Interface {}

extension TwilioEventsContracts.API.V1.Types.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Types"
        HTTP.Query.form(TwilioEventsContracts.API.V1.Types.Request.ListQuery.self)
    }
}

extension TwilioEventsContracts.API.V1.Types.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Types"
        \.type
    }
}

extension TwilioEventsContracts.API.V1.Types {
    public enum Request {}
}

extension TwilioEventsContracts.API.V1.Types.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("SchemaId")
        public var schemaId: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(schemaId: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.schemaId = schemaId
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioEventsContracts.API.V1.Types {
    public enum Reply {}
}

extension TwilioEventsContracts.API.V1.Types.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var types: [Twilio.Events.EventType]?
        public var meta: TwilioEventsContracts.API.V1.Types.Reply.List.Meta?

        public init(types: [Twilio.Events.EventType]? = nil, meta: TwilioEventsContracts.API.V1.Types.Reply.List.Meta? = nil) {
            self.types = types
            self.meta = meta
        }
    }
}

extension TwilioEventsContracts.API.V1.Types.Reply.List {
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
