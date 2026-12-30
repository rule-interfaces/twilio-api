public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Supersim {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sim: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var uniqueName: String?
        public var accountSid: String?
        public var iccid: String?
        public var status: Twilio.Supersim.Sim.Status?
        public var fleetSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            uniqueName: String? = nil,
            accountSid: String? = nil,
            iccid: String? = nil,
            status: Twilio.Supersim.Sim.Status? = nil,
            fleetSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.uniqueName = uniqueName
            self.accountSid = accountSid
            self.iccid = iccid
            self.status = status
            self.fleetSid = fleetSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Supersim.Sim.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new": .new
            case "ready": .ready
            case "active": .active
            case "inactive": .inactive
            case "scheduled": .scheduled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "new"
        case .ready: "ready"
        case .active: "active"
        case .inactive: "inactive"
        case .scheduled: "scheduled"
        case .other(let value): value
        }
    }
}

extension Twilio.Supersim.Sim {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case ready
        case active
        case inactive
        case scheduled
        case other(String)
    }
}
