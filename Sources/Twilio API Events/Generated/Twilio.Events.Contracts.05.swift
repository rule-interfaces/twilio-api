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

extension TwilioEventsContracts.API.V1.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SubscribedEvents: SubscribedEvents.Interface, Sendable {
        public protocol Interface {
            func list(
                subscriptionSid: String,
                _ query: TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Request.ListQuery
            ) async throws(Twilio.Events.Failure) -> TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Reply.List
            func create(
                subscriptionSid: String,
                _ request: TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Request.Create
            ) async throws(Twilio.Events.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Events.SubscriptionSubscribedEvent>
            func get(subscriptionSid: String, type: String) async throws(Twilio.Events.Failure) -> Twilio.Events.SubscriptionSubscribedEvent
            func update(
                subscriptionSid: String,
                type: String,
                _ request: TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Request.Update
            ) async throws(Twilio.Events.Failure) -> Twilio.Events.SubscriptionSubscribedEvent
            func delete(subscriptionSid: String, type: String) async throws(Twilio.Events.Failure)
        }
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents: HTTP.Interface {}

extension TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Subscriptions"
        \.subscriptionSid
        "SubscribedEvents"
        HTTP.Query.form(TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Request.ListQuery.self)
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Subscriptions"
        \.subscriptionSid
        "SubscribedEvents"
        HTTP.Body.form(TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Twilio.Events.SubscriptionSubscribedEvent.Codec>>, Twilio.Events.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Twilio.Events.SubscriptionSubscribedEvent.coder)), or: Twilio.Events.Failure.refusal)
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Subscriptions"
        \.subscriptionSid
        "SubscribedEvents"
        \.type
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Subscriptions"
        \.subscriptionSid
        "SubscribedEvents"
        \.type
        HTTP.Body.form(TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Request.Update.self)
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Subscriptions"
        \.subscriptionSid
        "SubscribedEvents"
        \.type
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents {
    public enum Request {}
}

extension TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Request {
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

extension TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Type")
        public var type: String
        @Named("SchemaVersion")
        public var schemaVersion: Int64?

        public init(type: String, schemaVersion: Int64? = nil) {
            self.type = type
            self.schemaVersion = schemaVersion
        }
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("SchemaVersion")
        public var schemaVersion: Int64?

        public init(schemaVersion: Int64? = nil) {
            self.schemaVersion = schemaVersion
        }
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents {
    public enum Reply {}
}

extension TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var types: [Twilio.Events.SubscriptionSubscribedEvent]?
        public var meta: TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Reply.List.Meta?

        public init(types: [Twilio.Events.SubscriptionSubscribedEvent]? = nil, meta: TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Reply.List.Meta? = nil) {
            self.types = types
            self.meta = meta
        }
    }
}

extension TwilioEventsContracts.API.V1.Subscriptions.SubscribedEvents.Reply.List {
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
