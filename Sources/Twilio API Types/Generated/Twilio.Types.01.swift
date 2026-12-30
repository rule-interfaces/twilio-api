public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressDependentPhoneNumber: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var phoneNumber: String?
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var voiceMethod: Twilio.AddressDependentPhoneNumber.VoiceMethod?
        public var voiceFallbackMethod: Twilio.AddressDependentPhoneNumber.VoiceFallbackMethod?
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var voiceCallerIdLookup: Bool?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var smsFallbackMethod: Twilio.AddressDependentPhoneNumber.SmsFallbackMethod?
        public var smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var smsMethod: Twilio.AddressDependentPhoneNumber.SmsMethod?
        public var smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var addressRequirements: Twilio.AddressDependentPhoneNumber.AddressRequirements?
        public var capabilities: JSON?
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var statusCallbackMethod: Twilio.AddressDependentPhoneNumber.StatusCallbackMethod?
        public var apiVersion: String?
        public var smsApplicationSid: String?
        public var voiceApplicationSid: String?
        public var trunkSid: String?
        public var emergencyStatus: Twilio.AddressDependentPhoneNumber.EmergencyStatus?
        public var emergencyAddressSid: String?
        public var uri: String?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            phoneNumber: String? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: Twilio.AddressDependentPhoneNumber.VoiceMethod? = nil,
            voiceFallbackMethod: Twilio.AddressDependentPhoneNumber.VoiceFallbackMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceCallerIdLookup: Bool? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            smsFallbackMethod: Twilio.AddressDependentPhoneNumber.SmsFallbackMethod? = nil,
            smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsMethod: Twilio.AddressDependentPhoneNumber.SmsMethod? = nil,
            smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            addressRequirements: Twilio.AddressDependentPhoneNumber.AddressRequirements? = nil,
            capabilities: JSON? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: Twilio.AddressDependentPhoneNumber.StatusCallbackMethod? = nil,
            apiVersion: String? = nil,
            smsApplicationSid: String? = nil,
            voiceApplicationSid: String? = nil,
            trunkSid: String? = nil,
            emergencyStatus: Twilio.AddressDependentPhoneNumber.EmergencyStatus? = nil,
            emergencyAddressSid: String? = nil,
            uri: String? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.phoneNumber = phoneNumber
            self.voiceUrl = voiceUrl
            self.voiceMethod = voiceMethod
            self.voiceFallbackMethod = voiceFallbackMethod
            self.voiceFallbackUrl = voiceFallbackUrl
            self.voiceCallerIdLookup = voiceCallerIdLookup
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.smsFallbackMethod = smsFallbackMethod
            self.smsFallbackUrl = smsFallbackUrl
            self.smsMethod = smsMethod
            self.smsUrl = smsUrl
            self.addressRequirements = addressRequirements
            self.capabilities = capabilities
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.apiVersion = apiVersion
            self.smsApplicationSid = smsApplicationSid
            self.voiceApplicationSid = voiceApplicationSid
            self.trunkSid = trunkSid
            self.emergencyStatus = emergencyStatus
            self.emergencyAddressSid = emergencyAddressSid
            self.uri = uri
        }
    }
}

extension Twilio.AddressDependentPhoneNumber.VoiceMethod {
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

extension Twilio.AddressDependentPhoneNumber.VoiceFallbackMethod {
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

extension Twilio.AddressDependentPhoneNumber.SmsFallbackMethod {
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

extension Twilio.AddressDependentPhoneNumber.SmsMethod {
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

extension Twilio.AddressDependentPhoneNumber.AddressRequirements {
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

extension Twilio.AddressDependentPhoneNumber.StatusCallbackMethod {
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

extension Twilio.AddressDependentPhoneNumber.EmergencyStatus {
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

extension Twilio.AddressDependentPhoneNumber {
    public enum VoiceMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.AddressDependentPhoneNumber {
    public enum VoiceFallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.AddressDependentPhoneNumber {
    public enum SmsFallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.AddressDependentPhoneNumber {
    public enum SmsMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.AddressDependentPhoneNumber {
    public enum AddressRequirements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case any
        case local
        case foreign
        case other(String)
    }
}

extension Twilio.AddressDependentPhoneNumber {
    public enum StatusCallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.AddressDependentPhoneNumber {
    public enum EmergencyStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
