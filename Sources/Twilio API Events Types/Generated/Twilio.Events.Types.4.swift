public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Events {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sink: Hashable, Sendable, JSON.Coded {
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var sid: String?
        public var sinkConfiguration: JSON?
        public var sinkType: Twilio.Events.Sink.SinkType?
        public var status: Twilio.Events.Sink.Status?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            sid: String? = nil,
            sinkConfiguration: JSON? = nil,
            sinkType: Twilio.Events.Sink.SinkType? = nil,
            status: Twilio.Events.Sink.Status? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.description = description
            self.sid = sid
            self.sinkConfiguration = sinkConfiguration
            self.sinkType = sinkType
            self.status = status
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Events.Sink.SinkType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "kinesis": .kinesis
            case "webhook": .webhook
            case "segment": .segment
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kinesis: "kinesis"
        case .webhook: "webhook"
        case .segment: "segment"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension Twilio.Events.Sink.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initialized": .initialized
            case "validating": .validating
            case "active": .active
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initialized: "initialized"
        case .validating: "validating"
        case .active: "active"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Twilio.Events.Sink {
    public enum SinkType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kinesis
        case webhook
        case segment
        case email
        case other(String)
    }
}

extension Twilio.Events.Sink {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initialized
        case validating
        case active
        case failed
        case other(String)
    }
}
