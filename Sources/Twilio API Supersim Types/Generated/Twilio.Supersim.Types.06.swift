public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Supersim {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpCommand: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var simSid: String?
        public var simIccid: String?
        public var status: Twilio.Supersim.IpCommand.Status?
        public var direction: Twilio.Supersim.IpCommand.Direction?
        public var deviceIp: String?
        public var devicePort: Int64?
        public var payloadType: Twilio.Supersim.IpCommand.PayloadType?
        public var payload: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            simSid: String? = nil,
            simIccid: String? = nil,
            status: Twilio.Supersim.IpCommand.Status? = nil,
            direction: Twilio.Supersim.IpCommand.Direction? = nil,
            deviceIp: String? = nil,
            devicePort: Int64? = nil,
            payloadType: Twilio.Supersim.IpCommand.PayloadType? = nil,
            payload: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.simSid = simSid
            self.simIccid = simIccid
            self.status = status
            self.direction = direction
            self.deviceIp = deviceIp
            self.devicePort = devicePort
            self.payloadType = payloadType
            self.payload = payload
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}

extension Twilio.Supersim.IpCommand.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "sent": .sent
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
        case .received: "received"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Twilio.Supersim.IpCommand.Direction {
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

extension Twilio.Supersim.IpCommand.PayloadType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "binary": .binary
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .binary: "binary"
        case .other(let value): value
        }
    }
}

extension Twilio.Supersim.IpCommand {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case sent
        case received
        case failed
        case other(String)
    }
}

extension Twilio.Supersim.IpCommand {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case toSim
        case fromSim
        case other(String)
    }
}

extension Twilio.Supersim.IpCommand {
    public enum PayloadType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case binary
        case other(String)
    }
}
