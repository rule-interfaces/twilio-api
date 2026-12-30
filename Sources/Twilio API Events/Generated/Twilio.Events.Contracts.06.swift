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
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            var subscribedEvents: TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents { get }
            func list(_ query: TwilioEventsContracts.API.V1.Subscriptions.Request.ListQuery) async throws(Twilio.Events.Failure) -> TwilioEventsContracts.API.V1.Subscriptions.Reply.List
            func create(_ request: TwilioEventsContracts.API.V1.Subscriptions.Request.Create) async throws(Twilio.Events.Failure) -> Twilio.Events.Subscription
            func get(subscriptionSid: String) async throws(Twilio.Events.Failure) -> Twilio.Events.Subscription
            func update(subscriptionSid: String, _ request: TwilioEventsContracts.API.V1.Subscriptions.Request.Update) async throws(Twilio.Events.Failure) -> Twilio.Events.Subscription
            func delete(subscriptionSid: String) async throws(Twilio.Events.Failure)
        }
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions: HTTP.Interface {}

extension TwilioEventsContracts.API.V1.Subscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Subscriptions"
        HTTP.Query.form(TwilioEventsContracts.API.V1.Subscriptions.Request.ListQuery.self)
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Subscriptions"
        HTTP.Body.form(TwilioEventsContracts.API.V1.Subscriptions.Request.Create.self)
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Subscriptions"
        \.subscriptionSid
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Subscriptions"
        \.subscriptionSid
        HTTP.Body.form(TwilioEventsContracts.API.V1.Subscriptions.Request.Update.self)
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Subscriptions"
        \.subscriptionSid
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions {
    public enum Request {}
}

extension TwilioEventsContracts.API.V1.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("SinkSid")
        public var sinkSid: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(sinkSid: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.sinkSid = sinkSid
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Description")
        public var description: String
        @Named("SinkSid")
        public var sinkSid: String
        @Named("Types")
        public var types: [[String: String]]

        public init(description: String, sinkSid: String, types: [[String: String]]) {
            self.description = description
            self.sinkSid = sinkSid
            self.types = types
        }
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Description")
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
        }
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions {
    public enum Reply {}
}

extension TwilioEventsContracts.API.V1.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var subscriptions: [Twilio.Events.Subscription]?
        public var meta: TwilioEventsContracts.API.V1.Subscriptions.Reply.List.Meta?

        public init(subscriptions: [Twilio.Events.Subscription]? = nil, meta: TwilioEventsContracts.API.V1.Subscriptions.Reply.List.Meta? = nil) {
            self.subscriptions = subscriptions
            self.meta = meta
        }
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions.Reply.List {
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
