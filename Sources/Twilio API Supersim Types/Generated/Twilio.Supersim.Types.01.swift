public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Supersim {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimBillingPeriod: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var simSid: String?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var periodType: Twilio.Supersim.SimBillingPeriod.PeriodType?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            simSid: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            periodType: Twilio.Supersim.SimBillingPeriod.PeriodType? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.simSid = simSid
            self.startTime = startTime
            self.endTime = endTime
            self.periodType = periodType
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
        }
    }
}

extension Twilio.Supersim.SimBillingPeriod.PeriodType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ready": .ready
            case "active": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ready: "ready"
        case .active: "active"
        case .other(let value): value
        }
    }
}

extension Twilio.Supersim.SimBillingPeriod {
    public enum PeriodType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ready
        case active
        case other(String)
    }
}
