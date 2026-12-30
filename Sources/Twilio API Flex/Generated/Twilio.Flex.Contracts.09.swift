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
    public struct FlexFlows: FlexFlows.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioFlexContracts.API.V1.FlexFlows.Request.ListQuery) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.FlexFlows.Reply.List
            func create(_ request: TwilioFlexContracts.API.V1.FlexFlows.Request.Create) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1FlexFlow
            func get(sid: String) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1FlexFlow
            func update(sid: String, _ request: TwilioFlexContracts.API.V1.FlexFlows.Request.Update) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1FlexFlow
            func delete(sid: String) async throws(Twilio.Flex.Failure)
        }
    }
}

extension TwilioFlexContracts.API.V1.FlexFlows: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.FlexFlows.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/FlexFlows"
        HTTP.Query.form(TwilioFlexContracts.API.V1.FlexFlows.Request.ListQuery.self)
    }
}

extension TwilioFlexContracts.API.V1.FlexFlows.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/FlexFlows"
        HTTP.Body.form(TwilioFlexContracts.API.V1.FlexFlows.Request.Create.self)
    }
}

extension TwilioFlexContracts.API.V1.FlexFlows.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/FlexFlows"
        \.sid
    }
}

extension TwilioFlexContracts.API.V1.FlexFlows.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/FlexFlows"
        \.sid
        HTTP.Body.form(TwilioFlexContracts.API.V1.FlexFlows.Request.Update.self)
    }
}

extension TwilioFlexContracts.API.V1.FlexFlows.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/FlexFlows"
        \.sid
    }
}

extension TwilioFlexContracts.API.V1.FlexFlows {
    public enum Request {}
}

extension TwilioFlexContracts.API.V1.FlexFlows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(friendlyName: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.friendlyName = friendlyName
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioFlexContracts.API.V1.FlexFlows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("ChatServiceSid")
        public var chatServiceSid: String
        @Named("ChannelType")
        public var channelType: TwilioFlexContracts.API.V1.FlexFlows.Request.Create.ChannelType
        @Named("ContactIdentity")
        public var contactIdentity: String?
        @Named("Enabled")
        public var enabled: Bool?
        @Named("IntegrationType")
        public var integrationType: TwilioFlexContracts.API.V1.FlexFlows.Request.Create.IntegrationType?
        @Named("Integration.FlowSid")
        public var integrationFlowSid: String?
        @Named("Integration.Url")
        public var integrationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Integration.WorkspaceSid")
        public var integrationWorkspaceSid: String?
        @Named("Integration.WorkflowSid")
        public var integrationWorkflowSid: String?
        @Named("Integration.Channel")
        public var integrationChannel: String?
        @Named("Integration.Timeout")
        public var integrationTimeout: Int64?
        @Named("Integration.Priority")
        public var integrationPriority: Int64?
        @Named("Integration.CreationOnMessage")
        public var integrationCreationOnMessage: Bool?
        @Named("LongLived")
        public var longLived: Bool?
        @Named("JanitorEnabled")
        public var janitorEnabled: Bool?
        @Named("Integration.RetryCount")
        public var integrationRetryCount: Int64?

        public init(
            friendlyName: String,
            chatServiceSid: String,
            channelType: TwilioFlexContracts.API.V1.FlexFlows.Request.Create.ChannelType,
            contactIdentity: String? = nil,
            enabled: Bool? = nil,
            integrationType: TwilioFlexContracts.API.V1.FlexFlows.Request.Create.IntegrationType? = nil,
            integrationFlowSid: String? = nil,
            integrationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            integrationWorkspaceSid: String? = nil,
            integrationWorkflowSid: String? = nil,
            integrationChannel: String? = nil,
            integrationTimeout: Int64? = nil,
            integrationPriority: Int64? = nil,
            integrationCreationOnMessage: Bool? = nil,
            longLived: Bool? = nil,
            janitorEnabled: Bool? = nil,
            integrationRetryCount: Int64? = nil
        ) {
            self.friendlyName = friendlyName
            self.chatServiceSid = chatServiceSid
            self.channelType = channelType
            self.contactIdentity = contactIdentity
            self.enabled = enabled
            self.integrationType = integrationType
            self.integrationFlowSid = integrationFlowSid
            self.integrationUrl = integrationUrl
            self.integrationWorkspaceSid = integrationWorkspaceSid
            self.integrationWorkflowSid = integrationWorkflowSid
            self.integrationChannel = integrationChannel
            self.integrationTimeout = integrationTimeout
            self.integrationPriority = integrationPriority
            self.integrationCreationOnMessage = integrationCreationOnMessage
            self.longLived = longLived
            self.janitorEnabled = janitorEnabled
            self.integrationRetryCount = integrationRetryCount
        }
    }
}

extension TwilioFlexContracts.API.V1.FlexFlows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("ChatServiceSid")
        public var chatServiceSid: String?
        @Named("ChannelType")
        public var channelType: TwilioFlexContracts.API.V1.FlexFlows.Request.Update.ChannelType?
        @Named("ContactIdentity")
        public var contactIdentity: String?
        @Named("Enabled")
        public var enabled: Bool?
        @Named("IntegrationType")
        public var integrationType: TwilioFlexContracts.API.V1.FlexFlows.Request.Update.IntegrationType?
        @Named("Integration.FlowSid")
        public var integrationFlowSid: String?
        @Named("Integration.Url")
        public var integrationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Integration.WorkspaceSid")
        public var integrationWorkspaceSid: String?
        @Named("Integration.WorkflowSid")
        public var integrationWorkflowSid: String?
        @Named("Integration.Channel")
        public var integrationChannel: String?
        @Named("Integration.Timeout")
        public var integrationTimeout: Int64?
        @Named("Integration.Priority")
        public var integrationPriority: Int64?
        @Named("Integration.CreationOnMessage")
        public var integrationCreationOnMessage: Bool?
        @Named("LongLived")
        public var longLived: Bool?
        @Named("JanitorEnabled")
        public var janitorEnabled: Bool?
        @Named("Integration.RetryCount")
        public var integrationRetryCount: Int64?

        public init(
            friendlyName: String? = nil,
            chatServiceSid: String? = nil,
            channelType: TwilioFlexContracts.API.V1.FlexFlows.Request.Update.ChannelType? = nil,
            contactIdentity: String? = nil,
            enabled: Bool? = nil,
            integrationType: TwilioFlexContracts.API.V1.FlexFlows.Request.Update.IntegrationType? = nil,
            integrationFlowSid: String? = nil,
            integrationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            integrationWorkspaceSid: String? = nil,
            integrationWorkflowSid: String? = nil,
            integrationChannel: String? = nil,
            integrationTimeout: Int64? = nil,
            integrationPriority: Int64? = nil,
            integrationCreationOnMessage: Bool? = nil,
            longLived: Bool? = nil,
            janitorEnabled: Bool? = nil,
            integrationRetryCount: Int64? = nil
        ) {
            self.friendlyName = friendlyName
            self.chatServiceSid = chatServiceSid
            self.channelType = channelType
            self.contactIdentity = contactIdentity
            self.enabled = enabled
            self.integrationType = integrationType
            self.integrationFlowSid = integrationFlowSid
            self.integrationUrl = integrationUrl
            self.integrationWorkspaceSid = integrationWorkspaceSid
            self.integrationWorkflowSid = integrationWorkflowSid
            self.integrationChannel = integrationChannel
            self.integrationTimeout = integrationTimeout
            self.integrationPriority = integrationPriority
            self.integrationCreationOnMessage = integrationCreationOnMessage
            self.longLived = longLived
            self.janitorEnabled = janitorEnabled
            self.integrationRetryCount = integrationRetryCount
        }
    }
}

extension TwilioFlexContracts.API.V1.FlexFlows {
    public enum Reply {}
}

extension TwilioFlexContracts.API.V1.FlexFlows.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var flexFlows: [Twilio.Flex.V1FlexFlow]?
        public var meta: TwilioFlexContracts.API.V1.FlexFlows.Reply.List.Meta?

        public init(flexFlows: [Twilio.Flex.V1FlexFlow]? = nil, meta: TwilioFlexContracts.API.V1.FlexFlows.Reply.List.Meta? = nil) {
            self.flexFlows = flexFlows
            self.meta = meta
        }
    }
}

extension TwilioFlexContracts.API.V1.FlexFlows.Reply.List {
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

extension TwilioFlexContracts.API.V1.FlexFlows.Request.Create.ChannelType {
    public var description: String { rawValue }
}

extension TwilioFlexContracts.API.V1.FlexFlows.Request.Create.IntegrationType {
    public var description: String { rawValue }
}

extension TwilioFlexContracts.API.V1.FlexFlows.Request.Create {
    public enum ChannelType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case sms
        case facebook
        case whatsapp
        case line
        case custom
    }
}

extension TwilioFlexContracts.API.V1.FlexFlows.Request.Create {
    public enum IntegrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case studio
        case external
        case task
    }
}

extension TwilioFlexContracts.API.V1.FlexFlows.Request.Update.ChannelType {
    public var description: String { rawValue }
}

extension TwilioFlexContracts.API.V1.FlexFlows.Request.Update.IntegrationType {
    public var description: String { rawValue }
}

extension TwilioFlexContracts.API.V1.FlexFlows.Request.Update {
    public enum ChannelType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case sms
        case facebook
        case whatsapp
        case line
        case custom
    }
}

extension TwilioFlexContracts.API.V1.FlexFlows.Request.Update {
    public enum IntegrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case studio
        case external
        case task
    }
}
