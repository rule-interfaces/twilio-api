public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SipDomain: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var apiVersion: String?
        public var authType: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var domainName: String?
        public var friendlyName: String?
        public var sid: String?
        public var uri: String?
        public var voiceFallbackMethod: Twilio.SipDomain.VoiceFallbackMethod?
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var voiceMethod: Twilio.SipDomain.VoiceMethod?
        public var voiceStatusCallbackMethod: Twilio.SipDomain.VoiceStatusCallbackMethod?
        public var voiceStatusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var subresourceUris: JSON?
        public var sipRegistration: Bool?
        public var emergencyCallingEnabled: Bool?
        public var secure: Bool?
        public var byocTrunkSid: String?
        public var emergencyCallerSid: String?

        public init(
            accountSid: String? = nil,
            apiVersion: String? = nil,
            authType: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            domainName: String? = nil,
            friendlyName: String? = nil,
            sid: String? = nil,
            uri: String? = nil,
            voiceFallbackMethod: Twilio.SipDomain.VoiceFallbackMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: Twilio.SipDomain.VoiceMethod? = nil,
            voiceStatusCallbackMethod: Twilio.SipDomain.VoiceStatusCallbackMethod? = nil,
            voiceStatusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            subresourceUris: JSON? = nil,
            sipRegistration: Bool? = nil,
            emergencyCallingEnabled: Bool? = nil,
            secure: Bool? = nil,
            byocTrunkSid: String? = nil,
            emergencyCallerSid: String? = nil
        ) {
            self.accountSid = accountSid
            self.apiVersion = apiVersion
            self.authType = authType
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.domainName = domainName
            self.friendlyName = friendlyName
            self.sid = sid
            self.uri = uri
            self.voiceFallbackMethod = voiceFallbackMethod
            self.voiceFallbackUrl = voiceFallbackUrl
            self.voiceMethod = voiceMethod
            self.voiceStatusCallbackMethod = voiceStatusCallbackMethod
            self.voiceStatusCallbackUrl = voiceStatusCallbackUrl
            self.voiceUrl = voiceUrl
            self.subresourceUris = subresourceUris
            self.sipRegistration = sipRegistration
            self.emergencyCallingEnabled = emergencyCallingEnabled
            self.secure = secure
            self.byocTrunkSid = byocTrunkSid
            self.emergencyCallerSid = emergencyCallerSid
        }
    }
}

extension Twilio.SipDomain.VoiceFallbackMethod {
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

extension Twilio.SipDomain.VoiceMethod {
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

extension Twilio.SipDomain.VoiceStatusCallbackMethod {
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

extension Twilio.SipDomain {
    public enum VoiceFallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.SipDomain {
    public enum VoiceMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.SipDomain {
    public enum VoiceStatusCallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
