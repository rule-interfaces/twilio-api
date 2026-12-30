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
    public struct RecordingTranscription: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var apiVersion: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var duration: String?
        public var price: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var priceUnit: Coder::Coder.Text<ISO.`4217`.Code>?
        public var recordingSid: String?
        public var sid: String?
        public var status: Twilio.RecordingTranscription.Status?
        public var transcriptionText: String?
        public var type: String?
        public var uri: String?

        public init(
            accountSid: String? = nil,
            apiVersion: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            duration: String? = nil,
            price: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil,
            priceUnit: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            recordingSid: String? = nil,
            sid: String? = nil,
            status: Twilio.RecordingTranscription.Status? = nil,
            transcriptionText: String? = nil,
            type: String? = nil,
            uri: String? = nil
        ) {
            self.accountSid = accountSid
            self.apiVersion = apiVersion
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.duration = duration
            self.price = price
            self.priceUnit = priceUnit
            self.recordingSid = recordingSid
            self.sid = sid
            self.status = status
            self.transcriptionText = transcriptionText
            self.type = type
            self.uri = uri
        }
    }
}

extension Twilio.RecordingTranscription.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in-progress": .inProgress
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in-progress"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Twilio.RecordingTranscription {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case other(String)
    }
}
