public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Voice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ByocTrunk: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var sid: String?
        public var friendlyName: String?
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var voiceMethod: Twilio.Voice.ByocTrunk.VoiceMethod?
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var voiceFallbackMethod: Twilio.Voice.ByocTrunk.VoiceFallbackMethod?
        public var statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var statusCallbackMethod: Twilio.Voice.ByocTrunk.StatusCallbackMethod?
        public var cnamLookupEnabled: Bool?
        public var connectionPolicySid: String?
        public var fromDomainSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            sid: String? = nil,
            friendlyName: String? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: Twilio.Voice.ByocTrunk.VoiceMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceFallbackMethod: Twilio.Voice.ByocTrunk.VoiceFallbackMethod? = nil,
            statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: Twilio.Voice.ByocTrunk.StatusCallbackMethod? = nil,
            cnamLookupEnabled: Bool? = nil,
            connectionPolicySid: String? = nil,
            fromDomainSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.sid = sid
            self.friendlyName = friendlyName
            self.voiceUrl = voiceUrl
            self.voiceMethod = voiceMethod
            self.voiceFallbackUrl = voiceFallbackUrl
            self.voiceFallbackMethod = voiceFallbackMethod
            self.statusCallbackUrl = statusCallbackUrl
            self.statusCallbackMethod = statusCallbackMethod
            self.cnamLookupEnabled = cnamLookupEnabled
            self.connectionPolicySid = connectionPolicySid
            self.fromDomainSid = fromDomainSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}

extension Twilio.Voice.ByocTrunk.VoiceMethod {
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

extension Twilio.Voice.ByocTrunk.VoiceFallbackMethod {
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

extension Twilio.Voice.ByocTrunk.StatusCallbackMethod {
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

extension Twilio.Voice.ByocTrunk {
    public enum VoiceMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Voice.ByocTrunk {
    public enum VoiceFallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Voice.ByocTrunk {
    public enum StatusCallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
