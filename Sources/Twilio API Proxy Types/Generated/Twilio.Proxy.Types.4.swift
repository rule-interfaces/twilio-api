public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Proxy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceSession: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var serviceSid: String?
        public var accountSid: String?
        public var dateStarted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateEnded: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateLastInteraction: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uniqueName: String?
        public var status: Twilio.Proxy.ServiceSession.Status?
        public var closedReason: String?
        public var ttl: Int64?
        public var mode: Twilio.Proxy.ServiceSession.Mode?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            serviceSid: String? = nil,
            accountSid: String? = nil,
            dateStarted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateEnded: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateLastInteraction: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uniqueName: String? = nil,
            status: Twilio.Proxy.ServiceSession.Status? = nil,
            closedReason: String? = nil,
            ttl: Int64? = nil,
            mode: Twilio.Proxy.ServiceSession.Mode? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.serviceSid = serviceSid
            self.accountSid = accountSid
            self.dateStarted = dateStarted
            self.dateEnded = dateEnded
            self.dateLastInteraction = dateLastInteraction
            self.dateExpiry = dateExpiry
            self.uniqueName = uniqueName
            self.status = status
            self.closedReason = closedReason
            self.ttl = ttl
            self.mode = mode
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Proxy.ServiceSession.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "in-progress": .inProgress
            case "closed": .closed
            case "failed": .failed
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .inProgress: "in-progress"
        case .closed: "closed"
        case .failed: "failed"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Twilio.Proxy.ServiceSession.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "message-only": .messageOnly
            case "voice-only": .voiceOnly
            case "voice-and-message": .voiceAndMessage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .messageOnly: "message-only"
        case .voiceOnly: "voice-only"
        case .voiceAndMessage: "voice-and-message"
        case .other(let value): value
        }
    }
}

extension Twilio.Proxy.ServiceSession {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case inProgress
        case closed
        case failed
        case unknown
        case other(String)
    }
}

extension Twilio.Proxy.ServiceSession {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case messageOnly
        case voiceOnly
        case voiceAndMessage
        case other(String)
    }
}
