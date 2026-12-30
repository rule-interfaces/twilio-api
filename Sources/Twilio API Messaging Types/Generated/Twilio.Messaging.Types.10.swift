public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1Service: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var inboundRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var inboundMethod: Twilio.Messaging.V1Service.InboundMethod?
        public var fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var fallbackMethod: Twilio.Messaging.V1Service.FallbackMethod?
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var stickySender: Bool?
        public var mmsConverter: Bool?
        public var smartEncoding: Bool?
        public var scanMessageContent: Twilio.Messaging.V1Service.ScanMessageContent?
        public var fallbackToLongCode: Bool?
        public var areaCodeGeomatch: Bool?
        public var synchronousValidation: Bool?
        public var validityPeriod: Int64?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?
        public var usecase: String?
        public var usAppToPersonRegistered: Bool?
        public var useInboundWebhookOnNumber: Bool?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            inboundRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            inboundMethod: Twilio.Messaging.V1Service.InboundMethod? = nil,
            fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            fallbackMethod: Twilio.Messaging.V1Service.FallbackMethod? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            stickySender: Bool? = nil,
            mmsConverter: Bool? = nil,
            smartEncoding: Bool? = nil,
            scanMessageContent: Twilio.Messaging.V1Service.ScanMessageContent? = nil,
            fallbackToLongCode: Bool? = nil,
            areaCodeGeomatch: Bool? = nil,
            synchronousValidation: Bool? = nil,
            validityPeriod: Int64? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil,
            usecase: String? = nil,
            usAppToPersonRegistered: Bool? = nil,
            useInboundWebhookOnNumber: Bool? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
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
            self.synchronousValidation = synchronousValidation
            self.validityPeriod = validityPeriod
            self.url = url
            self.links = links
            self.usecase = usecase
            self.usAppToPersonRegistered = usAppToPersonRegistered
            self.useInboundWebhookOnNumber = useInboundWebhookOnNumber
        }
    }
}

extension Twilio.Messaging.V1Service.InboundMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V1Service.FallbackMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V1Service.ScanMessageContent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inherit": .inherit
            case "enable": .enable
            case "disable": .disable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inherit: "inherit"
        case .enable: "enable"
        case .disable: "disable"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V1Service {
    public enum InboundMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Messaging.V1Service {
    public enum FallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Messaging.V1Service {
    public enum ScanMessageContent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inherit
        case enable
        case disable
        case other(String)
    }
}
