import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestDeliveryResult: Hashable, Sendable, JSON.Coded {
        public var outcome: Twilio.Webhooks.TestDeliveryResult.Outcome
        public var response: Twilio.Webhooks.TestDeliveryResult.Response
        public var timing: Twilio.Webhooks.TestDeliveryResult.Timing
        public var error: String?

        public init(
            outcome: Twilio.Webhooks.TestDeliveryResult.Outcome,
            response: Twilio.Webhooks.TestDeliveryResult.Response,
            timing: Twilio.Webhooks.TestDeliveryResult.Timing,
            error: String? = nil
        ) {
            self.outcome = outcome
            self.response = response
            self.timing = timing
            self.error = error
        }
    }
}

extension Twilio.Webhooks.TestDeliveryResult.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DELIVERED": .delivered
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delivered: "DELIVERED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Twilio.Webhooks.TestDeliveryResult {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delivered
        case failed
        case other(String)
    }
}

extension Twilio.Webhooks.TestDeliveryResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        @Named("statusCode")
        public var statusCode: Int64?
        public var headers: [String: [String]]?

        public init(statusCode: Int64? = nil, headers: [String: [String]]? = nil) {
            self.statusCode = statusCode
            self.headers = headers
        }
    }
}

extension Twilio.Webhooks.TestDeliveryResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Timing: Hashable, Sendable, JSON.Coded {
        @Named("totalMs")
        public var totalMs: Int64?

        public init(totalMs: Int64? = nil) {
            self.totalMs = totalMs
        }
    }
}
