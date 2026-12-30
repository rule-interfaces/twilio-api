public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Wireless {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sim: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var uniqueName: String?
        public var accountSid: String?
        public var ratePlanSid: String?
        public var friendlyName: String?
        public var iccid: String?
        public var eId: String?
        public var status: Twilio.Wireless.Sim.Status?
        public var resetStatus: String?
        public var commandsCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var commandsCallbackMethod: Twilio.Wireless.Sim.CommandsCallbackMethod?
        public var smsFallbackMethod: Twilio.Wireless.Sim.SmsFallbackMethod?
        public var smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var smsMethod: Twilio.Wireless.Sim.SmsMethod?
        public var smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var voiceFallbackMethod: Twilio.Wireless.Sim.VoiceFallbackMethod?
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var voiceMethod: Twilio.Wireless.Sim.VoiceMethod?
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?
        public var ipAddress: String?

        public init(
            sid: String? = nil,
            uniqueName: String? = nil,
            accountSid: String? = nil,
            ratePlanSid: String? = nil,
            friendlyName: String? = nil,
            iccid: String? = nil,
            eId: String? = nil,
            status: Twilio.Wireless.Sim.Status? = nil,
            resetStatus: String? = nil,
            commandsCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            commandsCallbackMethod: Twilio.Wireless.Sim.CommandsCallbackMethod? = nil,
            smsFallbackMethod: Twilio.Wireless.Sim.SmsFallbackMethod? = nil,
            smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsMethod: Twilio.Wireless.Sim.SmsMethod? = nil,
            smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceFallbackMethod: Twilio.Wireless.Sim.VoiceFallbackMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: Twilio.Wireless.Sim.VoiceMethod? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil,
            ipAddress: String? = nil
        ) {
            self.sid = sid
            self.uniqueName = uniqueName
            self.accountSid = accountSid
            self.ratePlanSid = ratePlanSid
            self.friendlyName = friendlyName
            self.iccid = iccid
            self.eId = eId
            self.status = status
            self.resetStatus = resetStatus
            self.commandsCallbackUrl = commandsCallbackUrl
            self.commandsCallbackMethod = commandsCallbackMethod
            self.smsFallbackMethod = smsFallbackMethod
            self.smsFallbackUrl = smsFallbackUrl
            self.smsMethod = smsMethod
            self.smsUrl = smsUrl
            self.voiceFallbackMethod = voiceFallbackMethod
            self.voiceFallbackUrl = voiceFallbackUrl
            self.voiceMethod = voiceMethod
            self.voiceUrl = voiceUrl
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.links = links
            self.ipAddress = ipAddress
        }
    }
}

extension Twilio.Wireless.Sim.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new": .new
            case "ready": .ready
            case "active": .active
            case "suspended": .suspended
            case "deactivated": .deactivated
            case "canceled": .canceled
            case "scheduled": .scheduled
            case "updating": .updating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "new"
        case .ready: "ready"
        case .active: "active"
        case .suspended: "suspended"
        case .deactivated: "deactivated"
        case .canceled: "canceled"
        case .scheduled: "scheduled"
        case .updating: "updating"
        case .other(let value): value
        }
    }
}

extension Twilio.Wireless.Sim.CommandsCallbackMethod {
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

extension Twilio.Wireless.Sim.SmsFallbackMethod {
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

extension Twilio.Wireless.Sim.SmsMethod {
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

extension Twilio.Wireless.Sim.VoiceFallbackMethod {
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

extension Twilio.Wireless.Sim.VoiceMethod {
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

extension Twilio.Wireless.Sim {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case ready
        case active
        case suspended
        case deactivated
        case canceled
        case scheduled
        case updating
        case other(String)
    }
}

extension Twilio.Wireless.Sim {
    public enum CommandsCallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Wireless.Sim {
    public enum SmsFallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Wireless.Sim {
    public enum SmsMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Wireless.Sim {
    public enum VoiceFallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Wireless.Sim {
    public enum VoiceMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
