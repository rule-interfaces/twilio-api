import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetryPolicy: Hashable, Sendable, JSON.Coded {
        @Named("retryCount")
        public var retryCount: Int64
        @Named("retryOn")
        public var retryOn: [Twilio.Webhooks.RetryPolicy.RetryOn]

        public init(retryCount: Int64, retryOn: [Twilio.Webhooks.RetryPolicy.RetryOn]) {
            self.retryCount = retryCount
            self.retryOn = retryOn
        }
    }
}

extension Twilio.Webhooks.RetryPolicy.RetryOn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HTTP_4XX": .http4Xx
            case "HTTP_5XX": .http5Xx
            case "CONNECTION_TIMEOUT": .connectionTimeout
            case "READ_TIMEOUT": .readTimeout
            case "ALL": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http4Xx: "HTTP_4XX"
        case .http5Xx: "HTTP_5XX"
        case .connectionTimeout: "CONNECTION_TIMEOUT"
        case .readTimeout: "READ_TIMEOUT"
        case .all: "ALL"
        case .other(let value): value
        }
    }
}

extension Twilio.Webhooks.RetryPolicy {
    public enum RetryOn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http4Xx
        case http5Xx
        case connectionTimeout
        case readTimeout
        case all
        case other(String)
    }
}
