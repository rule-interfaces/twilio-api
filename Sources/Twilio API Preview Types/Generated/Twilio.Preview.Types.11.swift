public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Preview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WirelessSim: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var uniqueName: String?
        public var accountSid: String?
        public var ratePlanSid: String?
        public var friendlyName: String?
        public var iccid: String?
        public var eId: String?
        public var status: String?
        public var commandsCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var commandsCallbackMethod: String?
        public var smsFallbackMethod: Twilio.Preview.WirelessSim.SmsFallbackMethod?
        public var smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var smsMethod: Twilio.Preview.WirelessSim.SmsMethod?
        public var smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var voiceFallbackMethod: Twilio.Preview.WirelessSim.VoiceFallbackMethod?
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var voiceMethod: Twilio.Preview.WirelessSim.VoiceMethod?
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            uniqueName: String? = nil,
            accountSid: String? = nil,
            ratePlanSid: String? = nil,
            friendlyName: String? = nil,
            iccid: String? = nil,
            eId: String? = nil,
            status: String? = nil,
            commandsCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            commandsCallbackMethod: String? = nil,
            smsFallbackMethod: Twilio.Preview.WirelessSim.SmsFallbackMethod? = nil,
            smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsMethod: Twilio.Preview.WirelessSim.SmsMethod? = nil,
            smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceFallbackMethod: Twilio.Preview.WirelessSim.VoiceFallbackMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: Twilio.Preview.WirelessSim.VoiceMethod? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.uniqueName = uniqueName
            self.accountSid = accountSid
            self.ratePlanSid = ratePlanSid
            self.friendlyName = friendlyName
            self.iccid = iccid
            self.eId = eId
            self.status = status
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
        }
    }
}

extension Twilio.Preview.WirelessSim.SmsFallbackMethod {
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

extension Twilio.Preview.WirelessSim.SmsMethod {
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

extension Twilio.Preview.WirelessSim.VoiceFallbackMethod {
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

extension Twilio.Preview.WirelessSim.VoiceMethod {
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

extension Twilio.Preview.WirelessSim {
    public enum SmsFallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Preview.WirelessSim {
    public enum SmsMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Preview.WirelessSim {
    public enum VoiceFallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Preview.WirelessSim {
    public enum VoiceMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
