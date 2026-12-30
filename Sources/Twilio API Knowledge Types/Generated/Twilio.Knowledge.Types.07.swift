public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Knowledge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Knowledge: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String
        public var status: Twilio.Knowledge.Knowledge.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var source: Twilio.Knowledge.KnowledgeSourceTypes?

        public init(
            name: String,
            id: String,
            status: Twilio.Knowledge.Knowledge.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            source: Twilio.Knowledge.KnowledgeSourceTypes? = nil
        ) {
            self.name = name
            self.id = id
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.source = source
        }
    }
}

extension Twilio.Knowledge.Knowledge.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SCHEDULED": .scheduled
            case "QUEUED": .queued
            case "PROCESSING": .processing
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "SCHEDULED"
        case .queued: "QUEUED"
        case .processing: "PROCESSING"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Twilio.Knowledge.Knowledge {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case queued
        case processing
        case completed
        case failed
        case other(String)
    }
}
