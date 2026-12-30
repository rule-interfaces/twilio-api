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
    public struct Operation: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("statusUrl")
        public var statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var status: Twilio.Webhooks.Operation.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("retentionPeriod")
        public var retentionPeriod: String
        public var error: Twilio.Webhooks.OperationError?
        @Named("resourceId")
        public var resourceId: String?
        @Named("completedAt")
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            status: Twilio.Webhooks.Operation.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            retentionPeriod: String,
            error: Twilio.Webhooks.OperationError? = nil,
            resourceId: String? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.statusUrl = statusUrl
            self.status = status
            self.createdAt = createdAt
            self.retentionPeriod = retentionPeriod
            self.error = error
            self.resourceId = resourceId
            self.completedAt = completedAt
        }
    }
}

extension Twilio.Webhooks.Operation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "RUNNING": .running
            case "COMPLETED": .completed
            case "CANCELLED": .cancelled
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .running: "RUNNING"
        case .completed: "COMPLETED"
        case .cancelled: "CANCELLED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Twilio.Webhooks.Operation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case running
        case completed
        case cancelled
        case failed
        case other(String)
    }
}
