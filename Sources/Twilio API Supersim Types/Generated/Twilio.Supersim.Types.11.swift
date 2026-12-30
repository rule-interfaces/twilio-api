public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Supersim {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmsCommand: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var simSid: String?
        public var payload: String?
        public var status: Twilio.Supersim.SmsCommand.Status?
        public var direction: Twilio.Supersim.SmsCommand.Direction?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            simSid: String? = nil,
            payload: String? = nil,
            status: Twilio.Supersim.SmsCommand.Status? = nil,
            direction: Twilio.Supersim.SmsCommand.Direction? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.simSid = simSid
            self.payload = payload
            self.status = status
            self.direction = direction
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}

extension Twilio.Supersim.SmsCommand.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "sent": .sent
            case "delivered": .delivered
            case "received": .received
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .sent: "sent"
        case .delivered: "delivered"
        case .received: "received"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Twilio.Supersim.SmsCommand.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "to_sim": .toSim
            case "from_sim": .fromSim
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .toSim: "to_sim"
        case .fromSim: "from_sim"
        case .other(let value): value
        }
    }
}

extension Twilio.Supersim.SmsCommand {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case sent
        case delivered
        case received
        case failed
        case other(String)
    }
}

extension Twilio.Supersim.SmsCommand {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toSim
        case fromSim
        case other(String)
    }
}
