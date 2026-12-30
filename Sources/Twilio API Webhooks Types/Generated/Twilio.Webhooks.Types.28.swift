public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuth2AuthProfile: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Twilio.Webhooks.OAuth2AuthProfile.TypeValue
        @Named("friendlyName")
        public var friendlyName: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("tokenUrl")
        public var tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("clientId")
        public var clientId: String
        @Named("clientSecret")
        public var clientSecret: String?
        public var scope: String?
        public var audience: String?
        @Named("clientCredentialsAuthMethod")
        public var clientCredentialsAuthMethod: Twilio.Webhooks.OAuth2AuthProfile.ClientCredentialsAuthMethod?

        public init(
            id: String,
            friendlyName: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            clientId: String,
            clientSecret: String? = nil,
            scope: String? = nil,
            audience: String? = nil,
            clientCredentialsAuthMethod: Twilio.Webhooks.OAuth2AuthProfile.ClientCredentialsAuthMethod? = nil
        ) {
            self.id = id
            self.friendlyName = friendlyName
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.tokenUrl = tokenUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scope = scope
            self.audience = audience
            self.clientCredentialsAuthMethod = clientCredentialsAuthMethod
            self.type = .oauth2
        }

        private init(
            id: String,
            type: Twilio.Webhooks.OAuth2AuthProfile.TypeValue,
            friendlyName: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            clientId: String,
            clientSecret: String?,
            scope: String?,
            audience: String?,
            clientCredentialsAuthMethod: Twilio.Webhooks.OAuth2AuthProfile.ClientCredentialsAuthMethod?
        ) {
            self.id = id
            self.type = type
            self.friendlyName = friendlyName
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.tokenUrl = tokenUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scope = scope
            self.audience = audience
            self.clientCredentialsAuthMethod = clientCredentialsAuthMethod
        }
    }
}

extension Twilio.Webhooks.OAuth2AuthProfile.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.OAuth2AuthProfile.ClientCredentialsAuthMethod {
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

extension Twilio.Webhooks.OAuth2AuthProfile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauth2 = "OAUTH2"
    }
}

extension Twilio.Webhooks.OAuth2AuthProfile {
    public enum ClientCredentialsAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientSecretPost
        case clientSecretBasic
        case other(String)
    }
}
