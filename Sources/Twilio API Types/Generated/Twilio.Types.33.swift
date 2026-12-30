public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncomingPhoneNumberTollFree: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var addressSid: String?
        public var addressRequirements: Twilio.IncomingPhoneNumberTollFree.AddressRequirements?
        public var apiVersion: String?
        public var beta: Bool?
        public var capabilities: Twilio.IncomingPhoneNumberTollFree.Capabilities?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var friendlyName: String?
        public var identitySid: String?
        public var phoneNumber: String?
        public var origin: String?
        public var sid: String?
        public var smsApplicationSid: String?
        public var smsFallbackMethod: Twilio.IncomingPhoneNumberTollFree.SmsFallbackMethod?
        public var smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var smsMethod: Twilio.IncomingPhoneNumberTollFree.SmsMethod?
        public var smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var statusCallbackMethod: Twilio.IncomingPhoneNumberTollFree.StatusCallbackMethod?
        public var trunkSid: String?
        public var uri: String?
        public var voiceReceiveMode: Twilio.IncomingPhoneNumberTollFree.VoiceReceiveMode?
        public var voiceApplicationSid: String?
        public var voiceCallerIdLookup: Bool?
        public var voiceFallbackMethod: Twilio.IncomingPhoneNumberTollFree.VoiceFallbackMethod?
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var voiceMethod: Twilio.IncomingPhoneNumberTollFree.VoiceMethod?
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var emergencyStatus: Twilio.IncomingPhoneNumberTollFree.EmergencyStatus?
        public var emergencyAddressSid: String?
        public var emergencyAddressStatus: Twilio.IncomingPhoneNumberTollFree.EmergencyAddressStatus?
        public var bundleSid: String?
        public var status: String?

        @inline(never)
        public init(
            accountSid: String? = nil,
            addressSid: String? = nil,
            addressRequirements: Twilio.IncomingPhoneNumberTollFree.AddressRequirements? = nil,
            apiVersion: String? = nil,
            beta: Bool? = nil,
            capabilities: Twilio.IncomingPhoneNumberTollFree.Capabilities? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            friendlyName: String? = nil,
            identitySid: String? = nil,
            phoneNumber: String? = nil,
            origin: String? = nil,
            sid: String? = nil,
            smsApplicationSid: String? = nil,
            smsFallbackMethod: Twilio.IncomingPhoneNumberTollFree.SmsFallbackMethod? = nil,
            smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsMethod: Twilio.IncomingPhoneNumberTollFree.SmsMethod? = nil,
            smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: Twilio.IncomingPhoneNumberTollFree.StatusCallbackMethod? = nil,
            trunkSid: String? = nil,
            uri: String? = nil,
            voiceReceiveMode: Twilio.IncomingPhoneNumberTollFree.VoiceReceiveMode? = nil,
            voiceApplicationSid: String? = nil,
            voiceCallerIdLookup: Bool? = nil,
            voiceFallbackMethod: Twilio.IncomingPhoneNumberTollFree.VoiceFallbackMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: Twilio.IncomingPhoneNumberTollFree.VoiceMethod? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            emergencyStatus: Twilio.IncomingPhoneNumberTollFree.EmergencyStatus? = nil,
            emergencyAddressSid: String? = nil,
            emergencyAddressStatus: Twilio.IncomingPhoneNumberTollFree.EmergencyAddressStatus? = nil,
            bundleSid: String? = nil,
            status: String? = nil
        ) {
            self.accountSid = accountSid
            self.addressSid = addressSid
            self.addressRequirements = addressRequirements
            self.apiVersion = apiVersion
            self.beta = beta
            self.capabilities = capabilities
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.friendlyName = friendlyName
            self.identitySid = identitySid
            self.phoneNumber = phoneNumber
            self.origin = origin
            self.sid = sid
            self.smsApplicationSid = smsApplicationSid
            self.smsFallbackMethod = smsFallbackMethod
            self.smsFallbackUrl = smsFallbackUrl
            self.smsMethod = smsMethod
            self.smsUrl = smsUrl
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.trunkSid = trunkSid
            self.uri = uri
            self.voiceReceiveMode = voiceReceiveMode
            self.voiceApplicationSid = voiceApplicationSid
            self.voiceCallerIdLookup = voiceCallerIdLookup
            self.voiceFallbackMethod = voiceFallbackMethod
            self.voiceFallbackUrl = voiceFallbackUrl
            self.voiceMethod = voiceMethod
            self.voiceUrl = voiceUrl
            self.emergencyStatus = emergencyStatus
            self.emergencyAddressSid = emergencyAddressSid
            self.emergencyAddressStatus = emergencyAddressStatus
            self.bundleSid = bundleSid
            self.status = status
        }
    }
}

extension Twilio.IncomingPhoneNumberTollFree.AddressRequirements {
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

extension Twilio.IncomingPhoneNumberTollFree.SmsFallbackMethod {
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

extension Twilio.IncomingPhoneNumberTollFree.SmsMethod {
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

extension Twilio.IncomingPhoneNumberTollFree.StatusCallbackMethod {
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

extension Twilio.IncomingPhoneNumberTollFree.VoiceReceiveMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "voice": .voice
            case "fax": .fax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voice: "voice"
        case .fax: "fax"
        case .other(let value): value
        }
    }
}

extension Twilio.IncomingPhoneNumberTollFree.VoiceFallbackMethod {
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

extension Twilio.IncomingPhoneNumberTollFree.VoiceMethod {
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

extension Twilio.IncomingPhoneNumberTollFree.EmergencyStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .inactive: "Inactive"
        case .other(let value): value
        }
    }
}

extension Twilio.IncomingPhoneNumberTollFree.EmergencyAddressStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "registered": .registered
            case "unregistered": .unregistered
            case "pending-registration": .pendingRegistration
            case "registration-failure": .registrationFailure
            case "pending-unregistration": .pendingUnregistration
            case "unregistration-failure": .unregistrationFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .registered: "registered"
        case .unregistered: "unregistered"
        case .pendingRegistration: "pending-registration"
        case .registrationFailure: "registration-failure"
        case .pendingUnregistration: "pending-unregistration"
        case .unregistrationFailure: "unregistration-failure"
        case .other(let value): value
        }
    }
}

extension Twilio.IncomingPhoneNumberTollFree {
    public enum AddressRequirements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case any
        case local
        case foreign
        case other(String)
    }
}

extension Twilio.IncomingPhoneNumberTollFree {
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

extension Twilio.IncomingPhoneNumberTollFree {
    public enum SmsFallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.IncomingPhoneNumberTollFree {
    public enum SmsMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.IncomingPhoneNumberTollFree {
    public enum StatusCallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.IncomingPhoneNumberTollFree {
    public enum VoiceReceiveMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case fax
        case other(String)
    }
}

extension Twilio.IncomingPhoneNumberTollFree {
    public enum VoiceFallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.IncomingPhoneNumberTollFree {
    public enum VoiceMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.IncomingPhoneNumberTollFree {
    public enum EmergencyStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Twilio.IncomingPhoneNumberTollFree {
    public enum EmergencyAddressStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case registered
        case unregistered
        case pendingRegistration
        case registrationFailure
        case pendingUnregistration
        case unregistrationFailure
        case other(String)
    }
}
