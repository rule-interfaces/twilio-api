public import Coder
public import Decimal
public import ISO_4217
public import JSON
import JSON_Decimal
import JSON_ISO_4217
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallRecording: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var apiVersion: String?
        public var callSid: String?
        public var conferenceSid: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var startTime: String?
        public var duration: String?
        public var sid: String?
        public var price: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var uri: String?
        public var encryptionDetails: JSON?
        public var priceUnit: Coder::Coder.Text<ISO.`4217`.Code>?
        public var status: Twilio.CallRecording.Status?
        public var channels: Int64?
        public var source: Twilio.CallRecording.Source?
        public var errorCode: Int64?
        public var track: String?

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
            price: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            uri: String? = nil,
            encryptionDetails: JSON? = nil,
            priceUnit: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            status: Twilio.CallRecording.Status? = nil,
            channels: Int64? = nil,
            source: Twilio.CallRecording.Source? = nil,
            errorCode: Int64? = nil,
            track: String? = nil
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
            self.uri = uri
            self.encryptionDetails = encryptionDetails
            self.priceUnit = priceUnit
            self.status = status
            self.channels = channels
            self.source = source
            self.errorCode = errorCode
            self.track = track
        }
    }
}

extension Twilio.CallRecording.Status {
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

extension Twilio.CallRecording.Source {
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

extension Twilio.CallRecording {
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

extension Twilio.CallRecording {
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
