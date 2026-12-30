public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecordingAddOnResult: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var status: Twilio.RecordingAddOnResult.Status?
        public var addOnSid: String?
        public var addOnConfigurationSid: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var dateCompleted: String?
        public var referenceSid: String?
        public var subresourceUris: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            status: Twilio.RecordingAddOnResult.Status? = nil,
            addOnSid: String? = nil,
            addOnConfigurationSid: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            dateCompleted: String? = nil,
            referenceSid: String? = nil,
            subresourceUris: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.status = status
            self.addOnSid = addOnSid
            self.addOnConfigurationSid = addOnConfigurationSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.dateCompleted = dateCompleted
            self.referenceSid = referenceSid
            self.subresourceUris = subresourceUris
        }
    }
}

extension Twilio.RecordingAddOnResult.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "completed": .completed
            case "deleted": .deleted
            case "failed": .failed
            case "in-progress": .inProgress
            case "init": .`init`
            case "processing": .processing
            case "queued": .queued
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .completed: "completed"
        case .deleted: "deleted"
        case .failed: "failed"
        case .inProgress: "in-progress"
        case .`init`: "init"
        case .processing: "processing"
        case .queued: "queued"
        case .other(let value): value
        }
    }
}

extension Twilio.RecordingAddOnResult {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case completed
        case deleted
        case failed
        case inProgress
        case `init`
        case processing
        case queued
        case other(String)
    }
}
