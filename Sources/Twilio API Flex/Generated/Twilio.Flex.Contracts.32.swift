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

extension TwilioFlexContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebChannels: WebChannels.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioFlexContracts.API.V1.WebChannels.Request.ListQuery) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.WebChannels.Reply.List
            func create(_ request: TwilioFlexContracts.API.V1.WebChannels.Request.Create) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1WebChannel
            func get(sid: String) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1WebChannel
            func update(sid: String, _ request: TwilioFlexContracts.API.V1.WebChannels.Request.Update) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1WebChannel
            func delete(sid: String) async throws(Twilio.Flex.Failure)
        }
    }
}

extension TwilioFlexContracts.API.V1.WebChannels: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.WebChannels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/WebChannels"
        HTTP.Query.form(TwilioFlexContracts.API.V1.WebChannels.Request.ListQuery.self)
    }
}

extension TwilioFlexContracts.API.V1.WebChannels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/WebChannels"
        HTTP.Body.form(TwilioFlexContracts.API.V1.WebChannels.Request.Create.self)
    }
}

extension TwilioFlexContracts.API.V1.WebChannels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/WebChannels"
        \.sid
    }
}

extension TwilioFlexContracts.API.V1.WebChannels.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/WebChannels"
        \.sid
        HTTP.Body.form(TwilioFlexContracts.API.V1.WebChannels.Request.Update.self)
    }
}

extension TwilioFlexContracts.API.V1.WebChannels.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/WebChannels"
        \.sid
    }
}

extension TwilioFlexContracts.API.V1.WebChannels {
    public enum Request {}
}

extension TwilioFlexContracts.API.V1.WebChannels.Request {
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

extension TwilioFlexContracts.API.V1.WebChannels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FlexFlowSid")
        public var flexFlowSid: String
        @Named("Identity")
        public var identity: String
        @Named("CustomerFriendlyName")
        public var customerFriendlyName: String
        @Named("ChatFriendlyName")
        public var chatFriendlyName: String
        @Named("ChatUniqueName")
        public var chatUniqueName: String?
        @Named("PreEngagementData")
        public var preEngagementData: String?

        public init(flexFlowSid: String, identity: String, customerFriendlyName: String, chatFriendlyName: String, chatUniqueName: String? = nil, preEngagementData: String? = nil) {
            self.flexFlowSid = flexFlowSid
            self.identity = identity
            self.customerFriendlyName = customerFriendlyName
            self.chatFriendlyName = chatFriendlyName
            self.chatUniqueName = chatUniqueName
            self.preEngagementData = preEngagementData
        }
    }
}

extension TwilioFlexContracts.API.V1.WebChannels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("ChatStatus")
        public var chatStatus: String?
        @Named("PostEngagementData")
        public var postEngagementData: String?

        public init(chatStatus: String? = nil, postEngagementData: String? = nil) {
            self.chatStatus = chatStatus
            self.postEngagementData = postEngagementData
        }
    }
}

extension TwilioFlexContracts.API.V1.WebChannels {
    public enum Reply {}
}

extension TwilioFlexContracts.API.V1.WebChannels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var flexChatChannels: [Twilio.Flex.V1WebChannel]?
        public var meta: TwilioFlexContracts.API.V1.WebChannels.Reply.List.Meta?

        public init(flexChatChannels: [Twilio.Flex.V1WebChannel]? = nil, meta: TwilioFlexContracts.API.V1.WebChannels.Reply.List.Meta? = nil) {
            self.flexChatChannels = flexChatChannels
            self.meta = meta
        }
    }
}

extension TwilioFlexContracts.API.V1.WebChannels.Reply.List {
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
