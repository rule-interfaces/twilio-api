public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Supersim {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SettingsUpdate: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var iccid: String?
        public var simSid: String?
        public var status: Twilio.Supersim.SettingsUpdate.Status?
        public var packages: [JSON]?
        public var dateCompleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            sid: String? = nil,
            iccid: String? = nil,
            simSid: String? = nil,
            status: Twilio.Supersim.SettingsUpdate.Status? = nil,
            packages: [JSON]? = nil,
            dateCompleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.sid = sid
            self.iccid = iccid
            self.simSid = simSid
            self.status = status
            self.packages = packages
            self.dateCompleted = dateCompleted
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
        }
    }
}

extension Twilio.Supersim.SettingsUpdate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scheduled": .scheduled
            case "in-progress": .inProgress
            case "successful": .successful
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "scheduled"
        case .inProgress: "in-progress"
        case .successful: "successful"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Twilio.Supersim.SettingsUpdate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case inProgress
        case successful
        case failed
        case other(String)
    }
}
