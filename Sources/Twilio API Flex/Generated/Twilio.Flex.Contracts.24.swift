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
public import Twilio_API_Flex_Types

extension TwilioFlexContracts.API.V1.Interactions.Channels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invites: Invites.Interface, Sendable {
        public protocol Interface {
            func list(
                interactionSid: String,
                channelSid: String,
                _ query: TwilioFlexContracts.API.V1.Interactions.Channels.Invites.Request.ListQuery
            ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Interactions.Channels.Invites.Reply.List
            func create(
                interactionSid: String,
                channelSid: String,
                _ request: TwilioFlexContracts.API.V1.Interactions.Channels.Invites.Request.Create
            ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InteractionChannelInvite
        }
    }
}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Invites: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Invites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Interactions"
        \.interactionSid
        "Channels"
        \.channelSid
        "Invites"
        HTTP.Query.form(TwilioFlexContracts.API.V1.Interactions.Channels.Invites.Request.ListQuery.self)
    }
}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Invites.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Interactions"
        \.interactionSid
        "Channels"
        \.channelSid
        "Invites"
        HTTP.Body.form(TwilioFlexContracts.API.V1.Interactions.Channels.Invites.Request.Create.self)
    }
}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Invites {
    public enum Request {}
}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Invites.Request {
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

extension TwilioFlexContracts.API.V1.Interactions.Channels.Invites.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Routing")
        public var routing: [String: String]

        public init(routing: [String: String]) {
            self.routing = routing
        }
    }
}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Invites {
    public enum Reply {}
}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Invites.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var invites: [Twilio.Flex.V1InteractionChannelInvite]?
        public var meta: TwilioFlexContracts.API.V1.Interactions.Channels.Invites.Reply.List.Meta?

        public init(invites: [Twilio.Flex.V1InteractionChannelInvite]? = nil, meta: TwilioFlexContracts.API.V1.Interactions.Channels.Invites.Reply.List.Meta? = nil) {
            self.invites = invites
            self.meta = meta
        }
    }
}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Invites.Reply.List {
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
