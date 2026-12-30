public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Verify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceWebhook: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var serviceSid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var eventTypes: [String]?
        public var status: Twilio.Verify.ServiceWebhook.Status?
        public var version: Twilio.Verify.ServiceWebhook.Version?
        public var webhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var webhookMethod: Twilio.Verify.ServiceWebhook.WebhookMethod?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            serviceSid: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            eventTypes: [String]? = nil,
            status: Twilio.Verify.ServiceWebhook.Status? = nil,
            version: Twilio.Verify.ServiceWebhook.Version? = nil,
            webhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhookMethod: Twilio.Verify.ServiceWebhook.WebhookMethod? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.serviceSid = serviceSid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.eventTypes = eventTypes
            self.status = status
            self.version = version
            self.webhookUrl = webhookUrl
            self.webhookMethod = webhookMethod
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}

extension Twilio.Verify.ServiceWebhook.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Twilio.Verify.ServiceWebhook.Version {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "v1": .v1
            case "v2": .v2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .v1: "v1"
        case .v2: "v2"
        case .other(let value): value
        }
    }
}

extension Twilio.Verify.ServiceWebhook.WebhookMethod {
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

extension Twilio.Verify.ServiceWebhook {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Twilio.Verify.ServiceWebhook {
    public enum Version: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v1
        case v2
        case other(String)
    }
}

extension Twilio.Verify.ServiceWebhook {
    public enum WebhookMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
