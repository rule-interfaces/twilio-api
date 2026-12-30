public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShortCode: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var apiVersion: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var friendlyName: String?
        public var shortCode: String?
        public var sid: String?
        public var smsFallbackMethod: Twilio.ShortCode.SmsFallbackMethod?
        public var smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var smsMethod: Twilio.ShortCode.SmsMethod?
        public var smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var uri: String?

        public init(
            accountSid: String? = nil,
            apiVersion: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            friendlyName: String? = nil,
            shortCode: String? = nil,
            sid: String? = nil,
            smsFallbackMethod: Twilio.ShortCode.SmsFallbackMethod? = nil,
            smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsMethod: Twilio.ShortCode.SmsMethod? = nil,
            smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            uri: String? = nil
        ) {
            self.accountSid = accountSid
            self.apiVersion = apiVersion
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.friendlyName = friendlyName
            self.shortCode = shortCode
            self.sid = sid
            self.smsFallbackMethod = smsFallbackMethod
            self.smsFallbackUrl = smsFallbackUrl
            self.smsMethod = smsMethod
            self.smsUrl = smsUrl
            self.uri = uri
        }
    }
}

extension Twilio.ShortCode.SmsFallbackMethod {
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

extension Twilio.ShortCode.SmsMethod {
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

extension Twilio.ShortCode {
    public enum SmsFallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.ShortCode {
    public enum SmsMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
