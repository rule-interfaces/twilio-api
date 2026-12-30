public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Store: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var id: String
        public var status: Twilio.Memory.Store.Status
        public var version: Int64
        public var description: String?
        @Named("intelligenceServiceId")
        public var intelligenceServiceId: String?
        @Named("dataAsOf")
        public var dataAsOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            displayName: String,
            id: String,
            status: Twilio.Memory.Store.Status,
            version: Int64,
            description: String? = nil,
            intelligenceServiceId: String? = nil,
            dataAsOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.displayName = displayName
            self.id = id
            self.status = status
            self.version = version
            self.description = description
            self.intelligenceServiceId = intelligenceServiceId
            self.dataAsOf = dataAsOf
        }
    }
}

extension Twilio.Memory.Store.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "QUEUED": .queued
            case "PROVISIONING": .provisioning
            case "ACTIVE": .active
            case "FAILED": .failed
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
        case .other(let value): value
        }
    }
}

extension Twilio.Memory.Store {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case provisioning
        case active
        case failed
        case other(String)
    }
}
