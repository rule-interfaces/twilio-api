import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedKeySignature: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Webhooks.SharedKeySignature.TypeValue
        @Named("sharedKeyId")
        public var sharedKeyId: String
        public var algorithm: Twilio.Webhooks.SharedKeySignature.Algorithm

        public init(sharedKeyId: String, algorithm: Twilio.Webhooks.SharedKeySignature.Algorithm) {
            self.sharedKeyId = sharedKeyId
            self.algorithm = algorithm
            self.type = .sharedKey
        }

        private init(type: Twilio.Webhooks.SharedKeySignature.TypeValue, sharedKeyId: String, algorithm: Twilio.Webhooks.SharedKeySignature.Algorithm) {
            self.type = type
            self.sharedKeyId = sharedKeyId
            self.algorithm = algorithm
        }
    }
}

extension Twilio.Webhooks.SharedKeySignature.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.SharedKeySignature.Algorithm {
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

extension Twilio.Webhooks.SharedKeySignature {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedKey = "SHARED_KEY"
    }
}

extension Twilio.Webhooks.SharedKeySignature {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hmacSha1
        case hmacSha256
        case other(String)
    }
}
