public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transcript: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var serviceSid: String?
        public var sid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Twilio.Intelligence.Transcript.Status?
        public var channel: JSON?
        public var dataLogging: Bool?
        public var languageCode: String?
        public var customerKey: String?
        public var mediaStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: Int64?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var redaction: Bool?
        public var encryptionCredentialSid: String?
        public var links: JSON?

        public init(
            accountSid: String? = nil,
            serviceSid: String? = nil,
            sid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Twilio.Intelligence.Transcript.Status? = nil,
            channel: JSON? = nil,
            dataLogging: Bool? = nil,
            languageCode: String? = nil,
            customerKey: String? = nil,
            mediaStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            duration: Int64? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            redaction: Bool? = nil,
            encryptionCredentialSid: String? = nil,
            links: JSON? = nil
        ) {
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.sid = sid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.status = status
            self.channel = channel
            self.dataLogging = dataLogging
            self.languageCode = languageCode
            self.customerKey = customerKey
            self.mediaStartTime = mediaStartTime
            self.duration = duration
            self.url = url
            self.redaction = redaction
            self.encryptionCredentialSid = encryptionCredentialSid
            self.links = links
        }
    }
}

extension Twilio.Intelligence.Transcript.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "in-progress": .inProgress
            case "completed": .completed
            case "new": .new
            case "failed": .failed
            case "canceled": .canceled
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .inProgress: "in-progress"
        case .completed: "completed"
        case .new: "new"
        case .failed: "failed"
        case .canceled: "canceled"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Twilio.Intelligence.Transcript {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case inProgress
        case completed
        case new
        case failed
        case canceled
        case error
        case other(String)
    }
}
