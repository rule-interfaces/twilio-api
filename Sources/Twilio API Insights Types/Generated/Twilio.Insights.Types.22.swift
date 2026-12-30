public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryJobSubmitResponse: Hashable, Sendable, JSON.Coded {
        @Named("operationId")
        public var operationId: String
        public var status: Twilio.Insights.QueryJobSubmitResponse.Status
        @Named("statusUrl")
        public var statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Rest
        public var additional: [String: JSON]

        public init(
            operationId: String,
            status: Twilio.Insights.QueryJobSubmitResponse.Status,
            statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            additional: [String: JSON] = [:]
        ) {
            self.operationId = operationId
            self.status = status
            self.statusUrl = statusUrl
            self.createdAt = createdAt
            self.additional = additional
        }
    }
}

extension Twilio.Insights.QueryJobSubmitResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "RUNNING": .running
            case "CANCELLED": .cancelled
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .running: "RUNNING"
        case .cancelled: "CANCELLED"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.QueryJobSubmitResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case cancelled
        case completed
        case failed
        case other(String)
    }
}
