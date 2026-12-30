public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizedConnectApp: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var connectAppCompanyName: String?
        public var connectAppDescription: String?
        public var connectAppFriendlyName: String?
        public var connectAppHomepageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var connectAppSid: String?
        public var permissions: [Twilio.AuthorizedConnectApp.Permissions]?
        public var uri: String?

        public init(
            accountSid: String? = nil,
            connectAppCompanyName: String? = nil,
            connectAppDescription: String? = nil,
            connectAppFriendlyName: String? = nil,
            connectAppHomepageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            connectAppSid: String? = nil,
            permissions: [Twilio.AuthorizedConnectApp.Permissions]? = nil,
            uri: String? = nil
        ) {
            self.accountSid = accountSid
            self.connectAppCompanyName = connectAppCompanyName
            self.connectAppDescription = connectAppDescription
            self.connectAppFriendlyName = connectAppFriendlyName
            self.connectAppHomepageUrl = connectAppHomepageUrl
            self.connectAppSid = connectAppSid
            self.permissions = permissions
            self.uri = uri
        }
    }
}

extension Twilio.AuthorizedConnectApp.Permissions {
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

extension Twilio.AuthorizedConnectApp {
    public enum Permissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case getAll
        case postAll
        case other(String)
    }
}
