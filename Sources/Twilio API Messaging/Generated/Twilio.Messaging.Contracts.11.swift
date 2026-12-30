public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension TwilioMessagingContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            var alphaSenders: TwilioMessagingContracts.API.V1.Services.AlphaSenders { get }
            var destinationAlphaSenders: TwilioMessagingContracts.API.V1.Services.DestinationAlphaSenders { get }
            var preregisteredUsa2p: TwilioMessagingContracts.API.V1.Services.PreregisteredUsa2p { get }
            var phoneNumbers: TwilioMessagingContracts.API.V1.Services.PhoneNumbers { get }
            var shortCodes: TwilioMessagingContracts.API.V1.Services.ShortCodes { get }
            var usecases: TwilioMessagingContracts.API.V1.Services.Usecases { get }
            var channelSenders: TwilioMessagingContracts.API.V1.Services.ChannelSenders { get }
            var compliance: TwilioMessagingContracts.API.V1.Services.Compliance { get }
            func list(_ query: TwilioMessagingContracts.API.V1.Services.Request.ListQuery) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.Services.Reply.List
            func create(_ request: TwilioMessagingContracts.API.V1.Services.Request.Create) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1Service
            func get(serviceSid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1Service
            func update(serviceSid: String, _ request: TwilioMessagingContracts.API.V1.Services.Request.Update) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1Service
            func delete(serviceSid: String) async throws(Twilio.Messaging.Failure)
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        HTTP.Query.form(TwilioMessagingContracts.API.V1.Services.Request.ListQuery.self)
    }
}

extension TwilioMessagingContracts.API.V1.Services.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        HTTP.Body.form(TwilioMessagingContracts.API.V1.Services.Request.Create.self)
    }
}

extension TwilioMessagingContracts.API.V1.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/Services/Usecases")
        "v1/Services"
        \.serviceSid
    }
}

extension TwilioMessagingContracts.API.V1.Services.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v1/Services/PreregisteredUsa2p")
        "v1/Services"
        \.serviceSid
        HTTP.Body.form(TwilioMessagingContracts.API.V1.Services.Request.Update.self)
    }
}

extension TwilioMessagingContracts.API.V1.Services.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
    }
}

extension TwilioMessagingContracts.API.V1.Services {
    public enum Request {}
}

extension TwilioMessagingContracts.API.V1.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?
        @Named("FriendlyNameQuery")
        public var friendlyNameQuery: String?
        @Named("SenderSidQuery")
        public var senderSidQuery: String?

        public init(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil, friendlyNameQuery: String? = nil, senderSidQuery: String? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
            self.friendlyNameQuery = friendlyNameQuery
            self.senderSidQuery = senderSidQuery
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("InboundRequestUrl")
        public var inboundRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("InboundMethod")
        public var inboundMethod: TwilioMessagingContracts.API.V1.Services.Request.Create.InboundMethod?
        @Named("FallbackUrl")
        public var fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("FallbackMethod")
        public var fallbackMethod: TwilioMessagingContracts.API.V1.Services.Request.Create.FallbackMethod?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StickySender")
        public var stickySender: Bool?
        @Named("MmsConverter")
        public var mmsConverter: Bool?
        @Named("SmartEncoding")
        public var smartEncoding: Bool?
        @Named("ScanMessageContent")
        public var scanMessageContent: TwilioMessagingContracts.API.V1.Services.Request.Create.ScanMessageContent?
        @Named("FallbackToLongCode")
        public var fallbackToLongCode: Bool?
        @Named("AreaCodeGeomatch")
        public var areaCodeGeomatch: Bool?
        @Named("ValidityPeriod")
        public var validityPeriod: Int64?
        @Named("SynchronousValidation")
        public var synchronousValidation: Bool?
        @Named("Usecase")
        public var usecase: String?
        @Named("UseInboundWebhookOnNumber")
        public var useInboundWebhookOnNumber: Bool?

        public init(
            friendlyName: String,
            inboundRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            inboundMethod: TwilioMessagingContracts.API.V1.Services.Request.Create.InboundMethod? = nil,
            fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            fallbackMethod: TwilioMessagingContracts.API.V1.Services.Request.Create.FallbackMethod? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            stickySender: Bool? = nil,
            mmsConverter: Bool? = nil,
            smartEncoding: Bool? = nil,
            scanMessageContent: TwilioMessagingContracts.API.V1.Services.Request.Create.ScanMessageContent? = nil,
            fallbackToLongCode: Bool? = nil,
            areaCodeGeomatch: Bool? = nil,
            validityPeriod: Int64? = nil,
            synchronousValidation: Bool? = nil,
            usecase: String? = nil,
            useInboundWebhookOnNumber: Bool? = nil
        ) {
            self.friendlyName = friendlyName
            self.inboundRequestUrl = inboundRequestUrl
            self.inboundMethod = inboundMethod
            self.fallbackUrl = fallbackUrl
            self.fallbackMethod = fallbackMethod
            self.statusCallback = statusCallback
            self.stickySender = stickySender
            self.mmsConverter = mmsConverter
            self.smartEncoding = smartEncoding
            self.scanMessageContent = scanMessageContent
            self.fallbackToLongCode = fallbackToLongCode
            self.areaCodeGeomatch = areaCodeGeomatch
            self.validityPeriod = validityPeriod
            self.synchronousValidation = synchronousValidation
            self.usecase = usecase
            self.useInboundWebhookOnNumber = useInboundWebhookOnNumber
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("InboundRequestUrl")
        public var inboundRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("InboundMethod")
        public var inboundMethod: TwilioMessagingContracts.API.V1.Services.Request.Update.InboundMethod?
        @Named("FallbackUrl")
        public var fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("FallbackMethod")
        public var fallbackMethod: TwilioMessagingContracts.API.V1.Services.Request.Update.FallbackMethod?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StickySender")
        public var stickySender: Bool?
        @Named("MmsConverter")
        public var mmsConverter: Bool?
        @Named("SmartEncoding")
        public var smartEncoding: Bool?
        @Named("ScanMessageContent")
        public var scanMessageContent: TwilioMessagingContracts.API.V1.Services.Request.Update.ScanMessageContent?
        @Named("FallbackToLongCode")
        public var fallbackToLongCode: Bool?
        @Named("AreaCodeGeomatch")
        public var areaCodeGeomatch: Bool?
        @Named("ValidityPeriod")
        public var validityPeriod: Int64?
        @Named("SynchronousValidation")
        public var synchronousValidation: Bool?
        @Named("Usecase")
        public var usecase: String?
        @Named("UseInboundWebhookOnNumber")
        public var useInboundWebhookOnNumber: Bool?

        public init(
            friendlyName: String? = nil,
            inboundRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            inboundMethod: TwilioMessagingContracts.API.V1.Services.Request.Update.InboundMethod? = nil,
            fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            fallbackMethod: TwilioMessagingContracts.API.V1.Services.Request.Update.FallbackMethod? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            stickySender: Bool? = nil,
            mmsConverter: Bool? = nil,
            smartEncoding: Bool? = nil,
            scanMessageContent: TwilioMessagingContracts.API.V1.Services.Request.Update.ScanMessageContent? = nil,
            fallbackToLongCode: Bool? = nil,
            areaCodeGeomatch: Bool? = nil,
            validityPeriod: Int64? = nil,
            synchronousValidation: Bool? = nil,
            usecase: String? = nil,
            useInboundWebhookOnNumber: Bool? = nil
        ) {
            self.friendlyName = friendlyName
            self.inboundRequestUrl = inboundRequestUrl
            self.inboundMethod = inboundMethod
            self.fallbackUrl = fallbackUrl
            self.fallbackMethod = fallbackMethod
            self.statusCallback = statusCallback
            self.stickySender = stickySender
            self.mmsConverter = mmsConverter
            self.smartEncoding = smartEncoding
            self.scanMessageContent = scanMessageContent
            self.fallbackToLongCode = fallbackToLongCode
            self.areaCodeGeomatch = areaCodeGeomatch
            self.validityPeriod = validityPeriod
            self.synchronousValidation = synchronousValidation
            self.usecase = usecase
            self.useInboundWebhookOnNumber = useInboundWebhookOnNumber
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services {
    public enum Reply {}
}

extension TwilioMessagingContracts.API.V1.Services.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var services: [Twilio.Messaging.V1Service]?
        public var meta: TwilioMessagingContracts.API.V1.Services.Reply.List.Meta?

        public init(services: [Twilio.Messaging.V1Service]? = nil, meta: TwilioMessagingContracts.API.V1.Services.Reply.List.Meta? = nil) {
            self.services = services
            self.meta = meta
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.Reply.List {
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

extension TwilioMessagingContracts.API.V1.Services.Request.Create.InboundMethod {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V1.Services.Request.Create.FallbackMethod {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V1.Services.Request.Create.ScanMessageContent {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V1.Services.Request.Create {
    public enum InboundMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioMessagingContracts.API.V1.Services.Request.Create {
    public enum FallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioMessagingContracts.API.V1.Services.Request.Create {
    public enum ScanMessageContent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inherit
        case enable
        case disable
    }
}

extension TwilioMessagingContracts.API.V1.Services.Request.Update.InboundMethod {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V1.Services.Request.Update.FallbackMethod {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V1.Services.Request.Update.ScanMessageContent {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V1.Services.Request.Update {
    public enum InboundMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioMessagingContracts.API.V1.Services.Request.Update {
    public enum FallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioMessagingContracts.API.V1.Services.Request.Update {
    public enum ScanMessageContent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inherit
        case enable
        case disable
    }
}
