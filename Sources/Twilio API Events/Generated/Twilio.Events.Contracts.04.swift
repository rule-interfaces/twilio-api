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
public import Twilio_API_Events_Types

extension TwilioEventsContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sinks: Sinks.Interface, Sendable {
        public protocol Interface {
            func get(sid: String) async throws(Twilio.Events.Failure) -> Twilio.Events.Sink
            func update(sid: String, _ request: TwilioEventsContracts.API.V1.Sinks.Request.Update) async throws(Twilio.Events.Failure) -> Twilio.Events.Sink
            func delete(sid: String) async throws(Twilio.Events.Failure)
            func list(_ query: TwilioEventsContracts.API.V1.Sinks.Request.ListQuery) async throws(Twilio.Events.Failure) -> TwilioEventsContracts.API.V1.Sinks.Reply.List
            func create(_ request: TwilioEventsContracts.API.V1.Sinks.Request.Create) async throws(Twilio.Events.Failure) -> Twilio.Events.Sink
            func test(sid: String) async throws(Twilio.Events.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Events.SinkTest>
            func validate(sid: String, _ request: TwilioEventsContracts.API.V1.Sinks.Request.Validate) async throws(Twilio.Events.Failure) -> Twilio.Events.SinkValidate
        }
    }
}

extension TwilioEventsContracts.API.V1.Sinks: HTTP.Interface {}

extension TwilioEventsContracts.API.V1.Sinks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Sinks"
        \.sid
    }
}

extension TwilioEventsContracts.API.V1.Sinks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Sinks"
        \.sid
        HTTP.Body.form(TwilioEventsContracts.API.V1.Sinks.Request.Update.self)
    }
}

extension TwilioEventsContracts.API.V1.Sinks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Sinks"
        \.sid
    }
}

extension TwilioEventsContracts.API.V1.Sinks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Sinks"
        HTTP.Query.form(TwilioEventsContracts.API.V1.Sinks.Request.ListQuery.self)
    }
}

extension TwilioEventsContracts.API.V1.Sinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Sinks"
        HTTP.Body.form(TwilioEventsContracts.API.V1.Sinks.Request.Create.self)
    }
}

extension TwilioEventsContracts.API.V1.Sinks.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Sinks"
        \.sid
        "Test"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Twilio.Events.SinkTest.Codec>>, Twilio.Events.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Twilio.Events.SinkTest.coder)), or: Twilio.Events.Failure.refusal)
    }
}

extension TwilioEventsContracts.API.V1.Sinks.Validate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Sinks"
        \.sid
        "Validate"
        HTTP.Body.form(TwilioEventsContracts.API.V1.Sinks.Request.Validate.self)
    }
}

extension TwilioEventsContracts.API.V1.Sinks {
    public enum Request {}
}

extension TwilioEventsContracts.API.V1.Sinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Description")
        public var description: String

        public init(description: String) {
            self.description = description
        }
    }
}

extension TwilioEventsContracts.API.V1.Sinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("InUse")
        public var inUse: Bool?
        @Named("Status")
        public var status: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(inUse: Bool? = nil, status: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.inUse = inUse
            self.status = status
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioEventsContracts.API.V1.Sinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Description")
        public var description: String
        @Named("SinkConfiguration")
        public var sinkConfiguration: [String: String]
        @Named("SinkType")
        public var sinkType: TwilioEventsContracts.API.V1.Sinks.Request.Create.SinkType

        public init(description: String, sinkConfiguration: [String: String], sinkType: TwilioEventsContracts.API.V1.Sinks.Request.Create.SinkType) {
            self.description = description
            self.sinkConfiguration = sinkConfiguration
            self.sinkType = sinkType
        }
    }
}

extension TwilioEventsContracts.API.V1.Sinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Validate: Hashable, Sendable, Form.Coded {
        @Named("TestId")
        public var testId: String

        public init(testId: String) {
            self.testId = testId
        }
    }
}

extension TwilioEventsContracts.API.V1.Sinks {
    public enum Reply {}
}

extension TwilioEventsContracts.API.V1.Sinks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var sinks: [Twilio.Events.Sink]?
        public var meta: TwilioEventsContracts.API.V1.Sinks.Reply.List.Meta?

        public init(sinks: [Twilio.Events.Sink]? = nil, meta: TwilioEventsContracts.API.V1.Sinks.Reply.List.Meta? = nil) {
            self.sinks = sinks
            self.meta = meta
        }
    }
}

extension TwilioEventsContracts.API.V1.Sinks.Reply.List {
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

extension TwilioEventsContracts.API.V1.Sinks.Request.Create.SinkType {
    public var description: String { rawValue }
}

extension TwilioEventsContracts.API.V1.Sinks.Request.Create {
    public enum SinkType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case kinesis
        case webhook
        case segment
        case email
    }
}
