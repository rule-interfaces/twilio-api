public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Knowledge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationStatus: Hashable, Sendable, JSON.Coded {
        @Named("operationId")
        public var operationId: String
        public var status: Twilio.Knowledge.OperationStatus.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("statusUrl")
        public var statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("completedAt")
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var result: Twilio.Knowledge.OperationResultResourceId?
        public var error: Twilio.Knowledge.OperationStatus.Error?
        @Named("resultUrl")
        public var resultUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            operationId: String,
            status: Twilio.Knowledge.OperationStatus.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            result: Twilio.Knowledge.OperationResultResourceId? = nil,
            error: Twilio.Knowledge.OperationStatus.Error? = nil,
            resultUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.operationId = operationId
            self.status = status
            self.createdAt = createdAt
            self.statusUrl = statusUrl
            self.completedAt = completedAt
            self.result = result
            self.error = error
            self.resultUrl = resultUrl
        }
    }
}

extension Twilio.Knowledge.OperationStatus.Status {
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

extension Twilio.Knowledge.OperationStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case cancelled
        case completed
        case failed
        case other(String)
    }
}

extension Twilio.Knowledge.OperationStatus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var type: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var title: String?
        public var code: Int64?
        public var detail: String?

        public init(type: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, title: String? = nil, code: Int64? = nil, detail: String? = nil) {
            self.type = type
            self.title = title
            self.code = code
            self.detail = detail
        }
    }
}
