public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V2.Channels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Senders: Senders.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioMessagingContracts.API.V2.Channels.Senders.Request.ListQuery
            ) async throws(Twilio.Messaging.Failure)
                -> HTTP.Reply.Message<TwilioMessagingContracts.API.V2.Channels.Senders.Reply.ListHeaders, TwilioMessagingContracts.API.V2.Channels.Senders.Reply.List>
            func create(
                _ request: TwilioMessagingContracts.API.V2.Channels.Senders.Request.Create
            ) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<TwilioMessagingContracts.API.V2.Channels.Senders.Reply.CreateHeaders, Twilio.Messaging.V2ChannelsSenderResponse>
            func get(
                sid: String
            ) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<TwilioMessagingContracts.API.V2.Channels.Senders.Reply.GetHeaders, Twilio.Messaging.V2ChannelsSenderResponse>
            func update(
                sid: String,
                _ request: TwilioMessagingContracts.API.V2.Channels.Senders.Request.Update
            ) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<TwilioMessagingContracts.API.V2.Channels.Senders.Reply.UpdateHeaders, Twilio.Messaging.V2ChannelsSenderUpdateResponse>
            func delete(sid: String) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<TwilioMessagingContracts.API.V2.Channels.Senders.Reply.DeleteHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders: HTTP.Interface {}

extension TwilioMessagingContracts.API.V2.Channels.Senders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Channels/Senders"
        HTTP.Query.form(TwilioMessagingContracts.API.V2.Channels.Senders.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMessagingContracts.API.V2.Channels.Senders.Reply.ListHeaders>,
                HTTP.Reply.JSON<TwilioMessagingContracts.API.V2.Channels.Senders.Reply.List.Codec>
            >,
            Twilio.Messaging.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioMessagingContracts.API.V2.Channels.Senders.Reply.ListHeaders.self),
                HTTP.Reply.JSON(TwilioMessagingContracts.API.V2.Channels.Senders.Reply.List.coder)
            ),
            or: Twilio.Messaging.Failure.refusal
        )
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Channels/Senders"
        HTTP.Body.json(TwilioMessagingContracts.API.V2.Channels.Senders.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMessagingContracts.API.V2.Channels.Senders.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Twilio.Messaging.V2ChannelsSenderResponse.Codec>
            >,
            Twilio.Messaging.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioMessagingContracts.API.V2.Channels.Senders.Reply.CreateHeaders.self), HTTP.Reply.JSON(Twilio.Messaging.V2ChannelsSenderResponse.coder)),
            or: Twilio.Messaging.Failure.refusal
        )
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Channels/Senders"
        \.sid
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMessagingContracts.API.V2.Channels.Senders.Reply.GetHeaders>,
                HTTP.Reply.JSON<Twilio.Messaging.V2ChannelsSenderResponse.Codec>
            >,
            Twilio.Messaging.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioMessagingContracts.API.V2.Channels.Senders.Reply.GetHeaders.self), HTTP.Reply.JSON(Twilio.Messaging.V2ChannelsSenderResponse.coder)),
            or: Twilio.Messaging.Failure.refusal
        )
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Channels/Senders"
        \.sid
        HTTP.Body.json(TwilioMessagingContracts.API.V2.Channels.Senders.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioMessagingContracts.API.V2.Channels.Senders.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Twilio.Messaging.V2ChannelsSenderUpdateResponse.Codec>
            >,
            Twilio.Messaging.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioMessagingContracts.API.V2.Channels.Senders.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Twilio.Messaging.V2ChannelsSenderUpdateResponse.coder)),
            or: Twilio.Messaging.Failure.refusal
        )
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Channels/Senders"
        \.sid
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioMessagingContracts.API.V2.Channels.Senders.Reply.DeleteHeaders>, HTTP.Reply.Nothing>,
            Twilio.Messaging.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(TwilioMessagingContracts.API.V2.Channels.Senders.Reply.DeleteHeaders.self), HTTP.Reply.Nothing()), or: Twilio.Messaging.Failure.refusal)
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders {
    public enum Request {}
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Channel")
        public var channel: String
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(channel: String, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.channel = channel
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var senderId: String?
        public var friendlyName: String?
        public var configuration: Twilio.Messaging.V2ChannelsSenderConfiguration?
        public var webhook: Twilio.Messaging.V2ChannelsSenderWebhook?
        public var profile: Twilio.Messaging.V2ChannelsSenderProfile?

        public init(
            senderId: String? = nil,
            friendlyName: String? = nil,
            configuration: Twilio.Messaging.V2ChannelsSenderConfiguration? = nil,
            webhook: Twilio.Messaging.V2ChannelsSenderWebhook? = nil,
            profile: Twilio.Messaging.V2ChannelsSenderProfile? = nil
        ) {
            self.senderId = senderId
            self.friendlyName = friendlyName
            self.configuration = configuration
            self.webhook = webhook
            self.profile = profile
        }
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var friendlyName: String?
        public var configuration: Twilio.Messaging.V2ChannelsSenderConfiguration?
        public var webhook: Twilio.Messaging.V2ChannelsSenderWebhook?
        public var profile: Twilio.Messaging.V2ChannelsSenderProfile?

        public init(
            friendlyName: String? = nil,
            configuration: Twilio.Messaging.V2ChannelsSenderConfiguration? = nil,
            webhook: Twilio.Messaging.V2ChannelsSenderWebhook? = nil,
            profile: Twilio.Messaging.V2ChannelsSenderProfile? = nil
        ) {
            self.friendlyName = friendlyName
            self.configuration = configuration
            self.webhook = webhook
            self.profile = profile
        }
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders {
    public enum Reply {}
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var tRequestId: String?

        public init(tRequestId: String? = nil) {
            self.tRequestId = tRequestId
        }
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var senders: [Twilio.Messaging.V2ChannelsSenderResponse]?
        public var meta: TwilioMessagingContracts.API.V2.Channels.Senders.Reply.List.Meta?

        public init(senders: [Twilio.Messaging.V2ChannelsSenderResponse]? = nil, meta: TwilioMessagingContracts.API.V2.Channels.Senders.Reply.List.Meta? = nil) {
            self.senders = senders
            self.meta = meta
        }
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var tRequestId: String?

        public init(tRequestId: String? = nil) {
            self.tRequestId = tRequestId
        }
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var tRequestId: String?

        public init(tRequestId: String? = nil) {
            self.tRequestId = tRequestId
        }
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var tRequestId: String?

        public init(tRequestId: String? = nil) {
            self.tRequestId = tRequestId
        }
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var tRequestId: String?

        public init(tRequestId: String? = nil) {
            self.tRequestId = tRequestId
        }
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Reply.ListHeaders {
    public static var names: [String] { ["T-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(tRequestId: values.tRequestId)
    }

    public var values: Values { .init(tRequestId: tRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("T-Request-Id")
        public var tRequestId: String?

        public init(tRequestId: String? = nil) {
            self.tRequestId = tRequestId
        }
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Reply.List {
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

extension TwilioMessagingContracts.API.V2.Channels.Senders.Reply.CreateHeaders {
    public static var names: [String] { ["T-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(tRequestId: values.tRequestId)
    }

    public var values: Values { .init(tRequestId: tRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("T-Request-Id")
        public var tRequestId: String?

        public init(tRequestId: String? = nil) {
            self.tRequestId = tRequestId
        }
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Reply.GetHeaders {
    public static var names: [String] { ["T-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(tRequestId: values.tRequestId)
    }

    public var values: Values { .init(tRequestId: tRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("T-Request-Id")
        public var tRequestId: String?

        public init(tRequestId: String? = nil) {
            self.tRequestId = tRequestId
        }
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Reply.UpdateHeaders {
    public static var names: [String] { ["T-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(tRequestId: values.tRequestId)
    }

    public var values: Values { .init(tRequestId: tRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("T-Request-Id")
        public var tRequestId: String?

        public init(tRequestId: String? = nil) {
            self.tRequestId = tRequestId
        }
    }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Reply.DeleteHeaders {
    public static var names: [String] { ["T-Request-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(tRequestId: values.tRequestId)
    }

    public var values: Values { .init(tRequestId: tRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMessagingContracts.API.V2.Channels.Senders.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("T-Request-Id")
        public var tRequestId: String?

        public init(tRequestId: String? = nil) {
            self.tRequestId = tRequestId
        }
    }
}
