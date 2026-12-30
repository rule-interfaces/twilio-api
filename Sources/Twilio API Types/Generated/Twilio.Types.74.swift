public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageTrigger: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var apiVersion: String?
        public var callbackMethod: Twilio.UsageTrigger.CallbackMethod?
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var currentValue: String?
        public var dateCreated: String?
        public var dateFired: String?
        public var dateUpdated: String?
        public var friendlyName: String?
        public var recurring: Twilio.UsageTrigger.Recurring?
        public var sid: String?
        public var triggerBy: Twilio.UsageTrigger.TriggerBy?
        public var triggerValue: String?
        public var uri: String?
        public var usageCategory: String?
        public var usageRecordUri: String?

        public init(
            accountSid: String? = nil,
            apiVersion: String? = nil,
            callbackMethod: Twilio.UsageTrigger.CallbackMethod? = nil,
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            currentValue: String? = nil,
            dateCreated: String? = nil,
            dateFired: String? = nil,
            dateUpdated: String? = nil,
            friendlyName: String? = nil,
            recurring: Twilio.UsageTrigger.Recurring? = nil,
            sid: String? = nil,
            triggerBy: Twilio.UsageTrigger.TriggerBy? = nil,
            triggerValue: String? = nil,
            uri: String? = nil,
            usageCategory: String? = nil,
            usageRecordUri: String? = nil
        ) {
            self.accountSid = accountSid
            self.apiVersion = apiVersion
            self.callbackMethod = callbackMethod
            self.callbackUrl = callbackUrl
            self.currentValue = currentValue
            self.dateCreated = dateCreated
            self.dateFired = dateFired
            self.dateUpdated = dateUpdated
            self.friendlyName = friendlyName
            self.recurring = recurring
            self.sid = sid
            self.triggerBy = triggerBy
            self.triggerValue = triggerValue
            self.uri = uri
            self.usageCategory = usageCategory
            self.usageRecordUri = usageRecordUri
        }
    }
}

extension Twilio.UsageTrigger.CallbackMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .other(let value): value
        }
    }
}

extension Twilio.UsageTrigger.Recurring {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "monthly": .monthly
            case "yearly": .yearly
            case "alltime": .alltime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .monthly: "monthly"
        case .yearly: "yearly"
        case .alltime: "alltime"
        case .other(let value): value
        }
    }
}

extension Twilio.UsageTrigger.TriggerBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "usage": .usage
            case "price": .price
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .usage: "usage"
        case .price: "price"
        case .other(let value): value
        }
    }
}

extension Twilio.UsageTrigger {
    public enum CallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.UsageTrigger {
    public enum Recurring: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case monthly
        case yearly
        case alltime
        case other(String)
    }
}

extension Twilio.UsageTrigger {
    public enum TriggerBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case usage
        case price
        case other(String)
    }
}
