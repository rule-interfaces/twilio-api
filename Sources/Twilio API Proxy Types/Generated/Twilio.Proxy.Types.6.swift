public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Proxy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var uniqueName: String?
        public var accountSid: String?
        public var chatInstanceSid: String?
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var defaultTtl: Int64?
        public var numberSelectionBehavior: Twilio.Proxy.Service.NumberSelectionBehavior?
        public var geoMatchLevel: Twilio.Proxy.Service.GeoMatchLevel?
        public var interceptCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var outOfSessionCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            uniqueName: String? = nil,
            accountSid: String? = nil,
            chatInstanceSid: String? = nil,
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            defaultTtl: Int64? = nil,
            numberSelectionBehavior: Twilio.Proxy.Service.NumberSelectionBehavior? = nil,
            geoMatchLevel: Twilio.Proxy.Service.GeoMatchLevel? = nil,
            interceptCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            outOfSessionCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.uniqueName = uniqueName
            self.accountSid = accountSid
            self.chatInstanceSid = chatInstanceSid
            self.callbackUrl = callbackUrl
            self.defaultTtl = defaultTtl
            self.numberSelectionBehavior = numberSelectionBehavior
            self.geoMatchLevel = geoMatchLevel
            self.interceptCallbackUrl = interceptCallbackUrl
            self.outOfSessionCallbackUrl = outOfSessionCallbackUrl
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Proxy.Service.NumberSelectionBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "avoid-sticky": .avoidSticky
            case "prefer-sticky": .preferSticky
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .avoidSticky: "avoid-sticky"
        case .preferSticky: "prefer-sticky"
        case .other(let value): value
        }
    }
}

extension Twilio.Proxy.Service.GeoMatchLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "area-code": .areaCode
            case "overlay": .overlay
            case "radius": .radius
            case "country": .country
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .areaCode: "area-code"
        case .overlay: "overlay"
        case .radius: "radius"
        case .country: "country"
        case .other(let value): value
        }
    }
}

extension Twilio.Proxy.Service {
    public enum NumberSelectionBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case avoidSticky
        case preferSticky
        case other(String)
    }
}

extension Twilio.Proxy.Service {
    public enum GeoMatchLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case areaCode
        case overlay
        case radius
        case country
        case other(String)
    }
}
