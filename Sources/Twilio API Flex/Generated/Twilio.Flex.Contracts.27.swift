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

extension TwilioFlexContracts.API.V1.Interactions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            var invites: TwilioFlexContracts.API.V1.Interactions.Channels.Invites { get }
            var participants: TwilioFlexContracts.API.V1.Interactions.Channels.Participants { get }
            var transfers: TwilioFlexContracts.API.V1.Interactions.Channels.Transfers { get }
            func list(
                interactionSid: String,
                _ query: TwilioFlexContracts.API.V1.Interactions.Channels.Request.ListQuery
            ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Interactions.Channels.Reply.List
            func get(interactionSid: String, channelSid: String) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InteractionChannel
            func update(
                interactionSid: String,
                channelSid: String,
                _ request: TwilioFlexContracts.API.V1.Interactions.Channels.Request.Update
            ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InteractionChannel
        }
    }
}

extension TwilioFlexContracts.API.V1.Interactions.Channels: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.Interactions.Channels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Interactions"
        \.interactionSid
        "Channels"
        HTTP.Query.form(TwilioFlexContracts.API.V1.Interactions.Channels.Request.ListQuery.self)
    }
}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Interactions"
        \.interactionSid
        "Channels"
        \.channelSid
    }
}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Interactions"
        \.interactionSid
        "Channels"
        \.channelSid
        HTTP.Body.form(TwilioFlexContracts.API.V1.Interactions.Channels.Request.Update.self)
    }
}

extension TwilioFlexContracts.API.V1.Interactions.Channels {
    public enum Request {}
}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Request {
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

extension TwilioFlexContracts.API.V1.Interactions.Channels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioFlexContracts.API.V1.Interactions.Channels.Request.Update.Status
        @Named("Routing")
        public var routing: [String: String]?

        public init(status: TwilioFlexContracts.API.V1.Interactions.Channels.Request.Update.Status, routing: [String: String]? = nil) {
            self.status = status
            self.routing = routing
        }
    }
}

extension TwilioFlexContracts.API.V1.Interactions.Channels {
    public enum Reply {}
}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var channels: [Twilio.Flex.V1InteractionChannel]?
        public var meta: TwilioFlexContracts.API.V1.Interactions.Channels.Reply.List.Meta?

        public init(channels: [Twilio.Flex.V1InteractionChannel]? = nil, meta: TwilioFlexContracts.API.V1.Interactions.Channels.Reply.List.Meta? = nil) {
            self.channels = channels
            self.meta = meta
        }
    }
}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Reply.List {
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

extension TwilioFlexContracts.API.V1.Interactions.Channels.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioFlexContracts.API.V1.Interactions.Channels.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case closed
        case inactive
    }
}
