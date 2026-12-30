public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostOAuth2Credentials: Hashable, Sendable, JSON.Coded {
        public let scheme: Twilio.Webhooks.PostOAuth2Credentials.Scheme
        @Named("tokenUrl")
        public var tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("clientId")
        public var clientId: String
        @Named("clientSecret")
        public var clientSecret: String
        public var scope: String?
        public var audience: String?
        @Named("clientCredentialsAuthMethod")
        public var clientCredentialsAuthMethod: Twilio.Webhooks.PostOAuth2Credentials.ClientCredentialsAuthMethod?

        public init(
            tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            clientId: String,
            clientSecret: String,
            scope: String? = nil,
            audience: String? = nil,
            clientCredentialsAuthMethod: Twilio.Webhooks.PostOAuth2Credentials.ClientCredentialsAuthMethod? = nil
        ) {
            self.tokenUrl = tokenUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scope = scope
            self.audience = audience
            self.clientCredentialsAuthMethod = clientCredentialsAuthMethod
            self.scheme = .oauth2
        }

        private init(
            scheme: Twilio.Webhooks.PostOAuth2Credentials.Scheme,
            tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            clientId: String,
            clientSecret: String,
            scope: String?,
            audience: String?,
            clientCredentialsAuthMethod: Twilio.Webhooks.PostOAuth2Credentials.ClientCredentialsAuthMethod?
        ) {
            self.scheme = scheme
            self.tokenUrl = tokenUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scope = scope
            self.audience = audience
            self.clientCredentialsAuthMethod = clientCredentialsAuthMethod
        }
    }
}

extension Twilio.Webhooks.PostOAuth2Credentials.Scheme {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.PostOAuth2Credentials.ClientCredentialsAuthMethod {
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

extension Twilio.Webhooks.PostOAuth2Credentials {
    public enum Scheme: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauth2 = "OAUTH2"
    }
}

extension Twilio.Webhooks.PostOAuth2Credentials {
    public enum ClientCredentialsAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientSecretPost
        case clientSecretBasic
        case other(String)
    }
}
