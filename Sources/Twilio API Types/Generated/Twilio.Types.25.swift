public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConferenceRecording: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var apiVersion: String?
        public var callSid: String?
        public var conferenceSid: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var startTime: String?
        public var duration: String?
        public var sid: String?
        public var price: String?
        public var priceUnit: Coder::Coder.Text<ISO.`4217`.Code>?
        public var status: Twilio.ConferenceRecording.Status?
        public var channels: Int64?
        public var source: Twilio.ConferenceRecording.Source?
        public var errorCode: Int64?
        public var encryptionDetails: JSON?
        public var uri: String?

        public init(
            accountSid: String? = nil,
            apiVersion: String? = nil,
            callSid: String? = nil,
            conferenceSid: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            startTime: String? = nil,
            duration: String? = nil,
            sid: String? = nil,
            price: String? = nil,
            priceUnit: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            status: Twilio.ConferenceRecording.Status? = nil,
            channels: Int64? = nil,
            source: Twilio.ConferenceRecording.Source? = nil,
            errorCode: Int64? = nil,
            encryptionDetails: JSON? = nil,
            uri: String? = nil
        ) {
            self.accountSid = accountSid
            self.apiVersion = apiVersion
            self.callSid = callSid
            self.conferenceSid = conferenceSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.startTime = startTime
            self.duration = duration
            self.sid = sid
            self.price = price
            self.priceUnit = priceUnit
            self.status = status
            self.channels = channels
            self.source = source
            self.errorCode = errorCode
            self.encryptionDetails = encryptionDetails
            self.uri = uri
        }
    }
}

extension Twilio.ConferenceRecording.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in-progress": .inProgress
            case "paused": .paused
            case "stopped": .stopped
            case "processing": .processing
            case "completed": .completed
            case "absent": .absent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in-progress"
        case .paused: "paused"
        case .stopped: "stopped"
        case .processing: "processing"
        case .completed: "completed"
        case .absent: "absent"
        case .other(let value): value
        }
    }
}

extension Twilio.ConferenceRecording.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DialVerb": .dialVerb
            case "Conference": .conference
            case "OutboundAPI": .outboundApi
            case "Trunking": .trunking
            case "RecordVerb": .recordVerb
            case "StartCallRecordingAPI": .startCallRecordingApi
            case "StartConferenceRecordingAPI": .startConferenceRecordingApi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dialVerb: "DialVerb"
        case .conference: "Conference"
        case .outboundApi: "OutboundAPI"
        case .trunking: "Trunking"
        case .recordVerb: "RecordVerb"
        case .startCallRecordingApi: "StartCallRecordingAPI"
        case .startConferenceRecordingApi: "StartConferenceRecordingAPI"
        case .other(let value): value
        }
    }
}

extension Twilio.ConferenceRecording {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case paused
        case stopped
        case processing
        case completed
        case absent
        case other(String)
    }
}

extension Twilio.ConferenceRecording {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dialVerb
        case conference
        case outboundApi
        case trunking
        case recordVerb
        case startCallRecordingApi
        case startConferenceRecordingApi
        case other(String)
    }
}
