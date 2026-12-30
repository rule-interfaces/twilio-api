public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomOperator: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var sid: String?
        public var friendlyName: String?
        public var description: String?
        public var author: String?
        public var operatorType: String?
        public var version: Int64?
        public var availability: Twilio.Intelligence.CustomOperator.Availability?
        public var config: JSON?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            sid: String? = nil,
            friendlyName: String? = nil,
            description: String? = nil,
            author: String? = nil,
            operatorType: String? = nil,
            version: Int64? = nil,
            availability: Twilio.Intelligence.CustomOperator.Availability? = nil,
            config: JSON? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.sid = sid
            self.friendlyName = friendlyName
            self.description = description
            self.author = author
            self.operatorType = operatorType
            self.version = version
            self.availability = availability
            self.config = config
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}

extension Twilio.Intelligence.CustomOperator.Availability {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "internal": .`internal`
            case "beta": .beta
            case "public": .`public`
            case "retired": .retired
            case "general-availability": .generalAvailability
            case "deprecated": .deprecated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`internal`: "internal"
        case .beta: "beta"
        case .`public`: "public"
        case .retired: "retired"
        case .generalAvailability: "general-availability"
        case .deprecated: "deprecated"
        case .other(let value): value
        }
    }
}

extension Twilio.Intelligence.CustomOperator {
    public enum Availability: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `internal`
        case beta
        case `public`
        case retired
        case generalAvailability
        case deprecated
        case other(String)
    }
}
