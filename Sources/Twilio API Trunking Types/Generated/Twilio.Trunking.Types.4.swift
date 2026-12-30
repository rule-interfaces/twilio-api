public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Trunking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrunkPhoneNumber: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var addressRequirements: Twilio.Trunking.TrunkPhoneNumber.AddressRequirements?
        public var apiVersion: String?
        public var beta: Bool?
        public var capabilities: Twilio.Trunking.TrunkPhoneNumber.Capabilities?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var friendlyName: String?
        public var links: JSON?
        public var phoneNumber: String?
        public var sid: String?
        public var smsApplicationSid: String?
        public var smsFallbackMethod: Twilio.Trunking.TrunkPhoneNumber.SmsFallbackMethod?
        public var smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var smsMethod: Twilio.Trunking.TrunkPhoneNumber.SmsMethod?
        public var smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var statusCallbackMethod: Twilio.Trunking.TrunkPhoneNumber.StatusCallbackMethod?
        public var trunkSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var voiceApplicationSid: String?
        public var voiceCallerIdLookup: Bool?
        public var voiceFallbackMethod: Twilio.Trunking.TrunkPhoneNumber.VoiceFallbackMethod?
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var voiceMethod: Twilio.Trunking.TrunkPhoneNumber.VoiceMethod?
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            addressRequirements: Twilio.Trunking.TrunkPhoneNumber.AddressRequirements? = nil,
            apiVersion: String? = nil,
            beta: Bool? = nil,
            capabilities: Twilio.Trunking.TrunkPhoneNumber.Capabilities? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            friendlyName: String? = nil,
            links: JSON? = nil,
            phoneNumber: String? = nil,
            sid: String? = nil,
            smsApplicationSid: String? = nil,
            smsFallbackMethod: Twilio.Trunking.TrunkPhoneNumber.SmsFallbackMethod? = nil,
            smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsMethod: Twilio.Trunking.TrunkPhoneNumber.SmsMethod? = nil,
            smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: Twilio.Trunking.TrunkPhoneNumber.StatusCallbackMethod? = nil,
            trunkSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceApplicationSid: String? = nil,
            voiceCallerIdLookup: Bool? = nil,
            voiceFallbackMethod: Twilio.Trunking.TrunkPhoneNumber.VoiceFallbackMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: Twilio.Trunking.TrunkPhoneNumber.VoiceMethod? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.addressRequirements = addressRequirements
            self.apiVersion = apiVersion
            self.beta = beta
            self.capabilities = capabilities
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.friendlyName = friendlyName
            self.links = links
            self.phoneNumber = phoneNumber
            self.sid = sid
            self.smsApplicationSid = smsApplicationSid
            self.smsFallbackMethod = smsFallbackMethod
            self.smsFallbackUrl = smsFallbackUrl
            self.smsMethod = smsMethod
            self.smsUrl = smsUrl
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.trunkSid = trunkSid
            self.url = url
            self.voiceApplicationSid = voiceApplicationSid
            self.voiceCallerIdLookup = voiceCallerIdLookup
            self.voiceFallbackMethod = voiceFallbackMethod
            self.voiceFallbackUrl = voiceFallbackUrl
            self.voiceMethod = voiceMethod
            self.voiceUrl = voiceUrl
        }
    }
}

extension Twilio.Trunking.TrunkPhoneNumber.AddressRequirements {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "any": .any
            case "local": .local
            case "foreign": .foreign
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .any: "any"
        case .local: "local"
        case .foreign: "foreign"
        case .other(let value): value
        }
    }
}

extension Twilio.Trunking.TrunkPhoneNumber.SmsFallbackMethod {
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

extension Twilio.Trunking.TrunkPhoneNumber.SmsMethod {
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

extension Twilio.Trunking.TrunkPhoneNumber.StatusCallbackMethod {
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

extension Twilio.Trunking.TrunkPhoneNumber.VoiceFallbackMethod {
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

extension Twilio.Trunking.TrunkPhoneNumber.VoiceMethod {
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

extension Twilio.Trunking.TrunkPhoneNumber {
    public enum AddressRequirements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case any
        case local
        case foreign
        case other(String)
    }
}

extension Twilio.Trunking.TrunkPhoneNumber {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var mms: Bool?
        public var sms: Bool?
        public var voice: Bool?
        public var fax: Bool?

        public init(mms: Bool? = nil, sms: Bool? = nil, voice: Bool? = nil, fax: Bool? = nil) {
            self.mms = mms
            self.sms = sms
            self.voice = voice
            self.fax = fax
        }
    }
}

extension Twilio.Trunking.TrunkPhoneNumber {
    public enum SmsFallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Trunking.TrunkPhoneNumber {
    public enum SmsMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Trunking.TrunkPhoneNumber {
    public enum StatusCallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Trunking.TrunkPhoneNumber {
    public enum VoiceFallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Trunking.TrunkPhoneNumber {
    public enum VoiceMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
