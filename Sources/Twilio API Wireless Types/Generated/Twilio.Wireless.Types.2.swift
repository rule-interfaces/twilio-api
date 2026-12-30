public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Wireless {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Command: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var simSid: String?
        public var command: String?
        public var commandMode: Twilio.Wireless.Command.CommandMode?
        public var transport: Twilio.Wireless.Command.Transport?
        public var deliveryReceiptRequested: Bool?
        public var status: Twilio.Wireless.Command.Status?
        public var direction: Twilio.Wireless.Command.Direction?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            simSid: String? = nil,
            command: String? = nil,
            commandMode: Twilio.Wireless.Command.CommandMode? = nil,
            transport: Twilio.Wireless.Command.Transport? = nil,
            deliveryReceiptRequested: Bool? = nil,
            status: Twilio.Wireless.Command.Status? = nil,
            direction: Twilio.Wireless.Command.Direction? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.simSid = simSid
            self.command = command
            self.commandMode = commandMode
            self.transport = transport
            self.deliveryReceiptRequested = deliveryReceiptRequested
            self.status = status
            self.direction = direction
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}

extension Twilio.Wireless.Command.CommandMode {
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

extension Twilio.Wireless.Command.Transport {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sms": .sms
            case "ip": .ip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sms: "sms"
        case .ip: "ip"
        case .other(let value): value
        }
    }
}

extension Twilio.Wireless.Command.Status {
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

extension Twilio.Wireless.Command.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "from_sim": .fromSim
            case "to_sim": .toSim
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fromSim: "from_sim"
        case .toSim: "to_sim"
        case .other(let value): value
        }
    }
}

extension Twilio.Wireless.Command {
    public enum CommandMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case binary
        case other(String)
    }
}

extension Twilio.Wireless.Command {
    public enum Transport: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sms
        case ip
        case other(String)
    }
}

extension Twilio.Wireless.Command {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case sent
        case delivered
        case received
        case failed
        case other(String)
    }
}

extension Twilio.Wireless.Command {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fromSim
        case toSim
        case other(String)
    }
}
