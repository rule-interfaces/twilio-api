public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Monitor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2AlarmBody: Hashable, Sendable, JSON.Coded {
        @Named("friendlyName")
        public var friendlyName: String
        @Named("queryType")
        public var queryType: Twilio.Monitor.V2AlarmBody.QueryType
        @Named("triggerValue")
        public var triggerValue: Int64
        @Named("timeWindow")
        public var timeWindow: Twilio.Monitor.V2AlarmBody.TimeWindow
        public var description: String
        public var enabled: Bool
        public var product: String
        @Named("alertConfigSid")
        public var alertConfigSid: String
        @Named("dateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("dateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var query: String?
        public var email: [Coder::Coder.Text<Email::Email.Address>]?
        public var webhook: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("consoleIndicator")
        public var consoleIndicator: Bool?

        public init(
            friendlyName: String,
            queryType: Twilio.Monitor.V2AlarmBody.QueryType,
            triggerValue: Int64,
            timeWindow: Twilio.Monitor.V2AlarmBody.TimeWindow,
            description: String,
            enabled: Bool,
            product: String,
            alertConfigSid: String,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            query: String? = nil,
            email: [Coder::Coder.Text<Email::Email.Address>]? = nil,
            webhook: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            consoleIndicator: Bool? = nil
        ) {
            self.friendlyName = friendlyName
            self.queryType = queryType
            self.triggerValue = triggerValue
            self.timeWindow = timeWindow
            self.description = description
            self.enabled = enabled
            self.product = product
            self.alertConfigSid = alertConfigSid
            self.dateUpdated = dateUpdated
            self.dateCreated = dateCreated
            self.query = query
            self.email = email
            self.webhook = webhook
            self.consoleIndicator = consoleIndicator
        }
    }
}

extension Twilio.Monitor.V2AlarmBody.QueryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ERROR_CODE": .errorCode
            case "LOG_LEVEL": .logLevel
            case "ALL": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .errorCode: "ERROR_CODE"
        case .logLevel: "LOG_LEVEL"
        case .all: "ALL"
        case .other(let value): value
        }
    }
}

extension Twilio.Monitor.V2AlarmBody.TimeWindow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIVE_MINS": .fiveMins
            case "FIFTEEN_MINS": .fifteenMins
            case "ONE_HOUR": .oneHour
            case "TWELVE_HOURS": .twelveHours
            case "ONE_DAY": .oneDay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fiveMins: "FIVE_MINS"
        case .fifteenMins: "FIFTEEN_MINS"
        case .oneHour: "ONE_HOUR"
        case .twelveHours: "TWELVE_HOURS"
        case .oneDay: "ONE_DAY"
        case .other(let value): value
        }
    }
}

extension Twilio.Monitor.V2AlarmBody {
    public enum QueryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case errorCode
        case logLevel
        case all
        case other(String)
    }
}

extension Twilio.Monitor.V2AlarmBody {
    public enum TimeWindow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fiveMins
        case fifteenMins
        case oneHour
        case twelveHours
        case oneDay
        case other(String)
    }
}
