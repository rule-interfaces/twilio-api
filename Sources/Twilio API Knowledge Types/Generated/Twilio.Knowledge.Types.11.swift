public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Knowledge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBase: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var id: String
        public var status: Twilio.Knowledge.KnowledgeBase.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: Int64
        public var description: String?

        public init(
            displayName: String,
            id: String,
            status: Twilio.Knowledge.KnowledgeBase.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: Int64,
            description: String? = nil
        ) {
            self.displayName = displayName
            self.id = id
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.version = version
            self.description = description
        }
    }
}

extension Twilio.Knowledge.KnowledgeBase.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "QUEUED": .queued
            case "PROVISIONING": .provisioning
            case "ACTIVE": .active
            case "FAILED": .failed
            case "DELETING": .deleting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "QUEUED"
        case .provisioning: "PROVISIONING"
        case .active: "ACTIVE"
        case .failed: "FAILED"
        case .deleting: "DELETING"
        case .other(let value): value
        }
    }
}

extension Twilio.Knowledge.KnowledgeBase {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case provisioning
        case active
        case failed
        case deleting
        case other(String)
    }
}
