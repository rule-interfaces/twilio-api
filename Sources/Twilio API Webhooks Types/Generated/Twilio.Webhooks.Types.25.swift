public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostOAuth2AuthProfile: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Webhooks.PostOAuth2AuthProfile.TypeValue
        @Named("tokenUrl")
        public var tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("clientId")
        public var clientId: String
        @Named("clientSecret")
        public var clientSecret: String
        @Named("friendlyName")
        public var friendlyName: String?
        public var scope: String?
        public var audience: String?
        @Named("clientCredentialsAuthMethod")
        public var clientCredentialsAuthMethod: Twilio.Webhooks.PostOAuth2AuthProfile.ClientCredentialsAuthMethod?

        public init(
            tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            clientId: String,
            clientSecret: String,
            friendlyName: String? = nil,
            scope: String? = nil,
            audience: String? = nil,
            clientCredentialsAuthMethod: Twilio.Webhooks.PostOAuth2AuthProfile.ClientCredentialsAuthMethod? = nil
        ) {
            self.tokenUrl = tokenUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.friendlyName = friendlyName
            self.scope = scope
            self.audience = audience
            self.clientCredentialsAuthMethod = clientCredentialsAuthMethod
            self.type = .oauth2
        }

        private init(
            type: Twilio.Webhooks.PostOAuth2AuthProfile.TypeValue,
            tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            clientId: String,
            clientSecret: String,
            friendlyName: String?,
            scope: String?,
            audience: String?,
            clientCredentialsAuthMethod: Twilio.Webhooks.PostOAuth2AuthProfile.ClientCredentialsAuthMethod?
        ) {
            self.type = type
            self.tokenUrl = tokenUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.friendlyName = friendlyName
            self.scope = scope
            self.audience = audience
            self.clientCredentialsAuthMethod = clientCredentialsAuthMethod
        }
    }
}

extension Twilio.Webhooks.PostOAuth2AuthProfile.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.PostOAuth2AuthProfile.ClientCredentialsAuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CLIENT_SECRET_POST": .clientSecretPost
            case "CLIENT_SECRET_BASIC": .clientSecretBasic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clientSecretPost: "CLIENT_SECRET_POST"
        case .clientSecretBasic: "CLIENT_SECRET_BASIC"
        case .other(let value): value
        }
    }
}

extension Twilio.Webhooks.PostOAuth2AuthProfile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauth2 = "OAUTH2"
    }
}

extension Twilio.Webhooks.PostOAuth2AuthProfile {
    public enum ClientCredentialsAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientSecretPost
        case clientSecretBasic
        case other(String)
    }
}
