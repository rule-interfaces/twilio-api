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
    public struct QueryJobStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("operationId")
        public var operationId: String
        public var status: Twilio.Insights.QueryJobStatusResponse.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("statusUrl")
        public var statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("completedAt")
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: Twilio.Insights.QueryJobStatusResponse.Error?
        @Named("resultUrl")
        public var resultUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("resultId")
        public var resultId: String?
        @Named("resultRetentionPeriod")
        public var resultRetentionPeriod: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            operationId: String,
            status: Twilio.Insights.QueryJobStatusResponse.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: Twilio.Insights.QueryJobStatusResponse.Error? = nil,
            resultUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            resultId: String? = nil,
            resultRetentionPeriod: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.operationId = operationId
            self.status = status
            self.createdAt = createdAt
            self.statusUrl = statusUrl
            self.completedAt = completedAt
            self.error = error
            self.resultUrl = resultUrl
            self.resultId = resultId
            self.resultRetentionPeriod = resultRetentionPeriod
            self.additional = additional
        }
    }
}

extension Twilio.Insights.QueryJobStatusResponse.Status {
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

extension Twilio.Insights.QueryJobStatusResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case cancelled
        case completed
        case failed
        case other(String)
    }
}

extension Twilio.Insights.QueryJobStatusResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: Int32
        public var message: String
        @Named("httpStatusCode")
        public var httpStatusCode: Int32
        public var detail: String?

        public init(code: Int32, message: String, httpStatusCode: Int32, detail: String? = nil) {
            self.code = code
            self.message = message
            self.httpStatusCode = httpStatusCode
            self.detail = detail
        }
    }
}
