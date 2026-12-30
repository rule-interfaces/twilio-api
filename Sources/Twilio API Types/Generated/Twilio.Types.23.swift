public import Coder
public import ISO_4217
public import JSON
import JSON_ISO_4217
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Call: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var parentCallSid: String?
        public var accountSid: String?
        public var to: String?
        public var toFormatted: String?
        public var from: String?
        public var fromFormatted: String?
        public var phoneNumberSid: String?
        public var status: Twilio.Call.Status?
        public var startTime: String?
        public var endTime: String?
        public var duration: String?
        public var price: String?
        public var priceUnit: Coder::Coder.Text<ISO.`4217`.Code>?
        public var direction: String?
        public var answeredBy: String?
        public var apiVersion: String?
        public var forwardedFrom: String?
        public var groupSid: String?
        public var callerName: String?
        public var queueTime: String?
        public var stirVerstat: String?
        public var trunkSid: String?
        public var uri: String?
        public var subresourceUris: JSON?

        public init(
            sid: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            parentCallSid: String? = nil,
            accountSid: String? = nil,
            to: String? = nil,
            toFormatted: String? = nil,
            from: String? = nil,
            fromFormatted: String? = nil,
            phoneNumberSid: String? = nil,
            status: Twilio.Call.Status? = nil,
            startTime: String? = nil,
            endTime: String? = nil,
            duration: String? = nil,
            price: String? = nil,
            priceUnit: Coder::Coder.Text<ISO.`4217`.Code>? = nil,
            direction: String? = nil,
            answeredBy: String? = nil,
            apiVersion: String? = nil,
            forwardedFrom: String? = nil,
            groupSid: String? = nil,
            callerName: String? = nil,
            queueTime: String? = nil,
            stirVerstat: String? = nil,
            trunkSid: String? = nil,
            uri: String? = nil,
            subresourceUris: JSON? = nil
        ) {
            self.sid = sid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.parentCallSid = parentCallSid
            self.accountSid = accountSid
            self.to = to
            self.toFormatted = toFormatted
            self.from = from
            self.fromFormatted = fromFormatted
            self.phoneNumberSid = phoneNumberSid
            self.status = status
            self.startTime = startTime
            self.endTime = endTime
            self.duration = duration
            self.price = price
            self.priceUnit = priceUnit
            self.direction = direction
            self.answeredBy = answeredBy
            self.apiVersion = apiVersion
            self.forwardedFrom = forwardedFrom
            self.groupSid = groupSid
            self.callerName = callerName
            self.queueTime = queueTime
            self.stirVerstat = stirVerstat
            self.trunkSid = trunkSid
            self.uri = uri
            self.subresourceUris = subresourceUris
        }
    }
}

extension Twilio.Call.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "ringing": .ringing
            case "in-progress": .inProgress
            case "completed": .completed
            case "busy": .busy
            case "failed": .failed
            case "no-answer": .noAnswer
            case "canceled": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .ringing: "ringing"
        case .inProgress: "in-progress"
        case .completed: "completed"
        case .busy: "busy"
        case .failed: "failed"
        case .noAnswer: "no-answer"
        case .canceled: "canceled"
        case .other(let value): value
        }
    }
}

extension Twilio.Call {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case ringing
        case inProgress
        case completed
        case busy
        case failed
        case noAnswer
        case canceled
        case other(String)
    }
}
