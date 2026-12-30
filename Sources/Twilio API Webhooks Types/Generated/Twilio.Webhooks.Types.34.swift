public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountAuthTokenSignature: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Webhooks.AccountAuthTokenSignature.TypeValue
        public var algorithm: Twilio.Webhooks.AccountAuthTokenSignature.Algorithm

        public init(algorithm: Twilio.Webhooks.AccountAuthTokenSignature.Algorithm) {
            self.algorithm = algorithm
            self.type = .accountAuthToken
        }

        private init(type: Twilio.Webhooks.AccountAuthTokenSignature.TypeValue, algorithm: Twilio.Webhooks.AccountAuthTokenSignature.Algorithm) {
            self.type = type
            self.algorithm = algorithm
        }
    }
}

extension Twilio.Webhooks.AccountAuthTokenSignature.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.AccountAuthTokenSignature.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HMAC_SHA1": .hmacSha1
            case "HMAC_SHA256": .hmacSha256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hmacSha1: "HMAC_SHA1"
        case .hmacSha256: "HMAC_SHA256"
        case .other(let value): value
        }
    }
}

extension Twilio.Webhooks.AccountAuthTokenSignature {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountAuthToken = "ACCOUNT_AUTH_TOKEN"
    }
}

extension Twilio.Webhooks.AccountAuthTokenSignature {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hmacSha1
        case hmacSha256
        case other(String)
    }
}
