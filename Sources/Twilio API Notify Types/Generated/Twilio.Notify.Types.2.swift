public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Notify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNotification: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var identities: [String]?
        public var tags: [String]?
        public var segments: [String]?
        public var priority: Twilio.Notify.ServiceNotification.Priority?
        public var ttl: Int64?
        public var title: String?
        public var body: String?
        public var sound: String?
        public var action: String?
        public var data: JSON?
        public var apn: JSON?
        public var gcm: JSON?
        public var fcm: JSON?
        public var sms: JSON?
        public var facebookMessenger: JSON?
        public var alexa: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            identities: [String]? = nil,
            tags: [String]? = nil,
            segments: [String]? = nil,
            priority: Twilio.Notify.ServiceNotification.Priority? = nil,
            ttl: Int64? = nil,
            title: String? = nil,
            body: String? = nil,
            sound: String? = nil,
            action: String? = nil,
            data: JSON? = nil,
            apn: JSON? = nil,
            gcm: JSON? = nil,
            fcm: JSON? = nil,
            sms: JSON? = nil,
            facebookMessenger: JSON? = nil,
            alexa: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.dateCreated = dateCreated
            self.identities = identities
            self.tags = tags
            self.segments = segments
            self.priority = priority
            self.ttl = ttl
            self.title = title
            self.body = body
            self.sound = sound
            self.action = action
            self.data = data
            self.apn = apn
            self.gcm = gcm
            self.fcm = fcm
            self.sms = sms
            self.facebookMessenger = facebookMessenger
            self.alexa = alexa
        }
    }
}

extension Twilio.Notify.ServiceNotification.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high": .high
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "high"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension Twilio.Notify.ServiceNotification {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case other(String)
    }
}
