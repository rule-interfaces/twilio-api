public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectApp: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var authorizeRedirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var companyName: String?
        public var deauthorizeCallbackMethod: Twilio.ConnectApp.DeauthorizeCallbackMethod?
        public var deauthorizeCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var description: String?
        public var friendlyName: String?
        public var homepageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var permissions: [Twilio.ConnectApp.Permissions]?
        public var sid: String?
        public var uri: String?

        public init(
            accountSid: String? = nil,
            authorizeRedirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            companyName: String? = nil,
            deauthorizeCallbackMethod: Twilio.ConnectApp.DeauthorizeCallbackMethod? = nil,
            deauthorizeCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            description: String? = nil,
            friendlyName: String? = nil,
            homepageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            permissions: [Twilio.ConnectApp.Permissions]? = nil,
            sid: String? = nil,
            uri: String? = nil
        ) {
            self.accountSid = accountSid
            self.authorizeRedirectUrl = authorizeRedirectUrl
            self.companyName = companyName
            self.deauthorizeCallbackMethod = deauthorizeCallbackMethod
            self.deauthorizeCallbackUrl = deauthorizeCallbackUrl
            self.description = description
            self.friendlyName = friendlyName
            self.homepageUrl = homepageUrl
            self.permissions = permissions
            self.sid = sid
            self.uri = uri
        }
    }
}

extension Twilio.ConnectApp.DeauthorizeCallbackMethod {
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

extension Twilio.ConnectApp.Permissions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "get-all": .getAll
            case "post-all": .postAll
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .getAll: "get-all"
        case .postAll: "post-all"
        case .other(let value): value
        }
    }
}

extension Twilio.ConnectApp {
    public enum DeauthorizeCallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.ConnectApp {
    public enum Permissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case getAll
        case postAll
        case other(String)
    }
}
