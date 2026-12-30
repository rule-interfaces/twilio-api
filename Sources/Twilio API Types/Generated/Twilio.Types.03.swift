public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Application: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var apiVersion: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var friendlyName: String?
        public var messageStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var sid: String?
        public var smsFallbackMethod: Twilio.Application.SmsFallbackMethod?
        public var smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var smsMethod: Twilio.Application.SmsMethod?
        public var smsStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var statusCallbackMethod: Twilio.Application.StatusCallbackMethod?
        public var uri: String?
        public var voiceCallerIdLookup: Bool?
        public var voiceFallbackMethod: Twilio.Application.VoiceFallbackMethod?
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var voiceMethod: Twilio.Application.VoiceMethod?
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var publicApplicationConnectEnabled: Bool?

        public init(
            accountSid: String? = nil,
            apiVersion: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            friendlyName: String? = nil,
            messageStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            sid: String? = nil,
            smsFallbackMethod: Twilio.Application.SmsFallbackMethod? = nil,
            smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsMethod: Twilio.Application.SmsMethod? = nil,
            smsStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: Twilio.Application.StatusCallbackMethod? = nil,
            uri: String? = nil,
            voiceCallerIdLookup: Bool? = nil,
            voiceFallbackMethod: Twilio.Application.VoiceFallbackMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: Twilio.Application.VoiceMethod? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            publicApplicationConnectEnabled: Bool? = nil
        ) {
            self.accountSid = accountSid
            self.apiVersion = apiVersion
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.friendlyName = friendlyName
            self.messageStatusCallback = messageStatusCallback
            self.sid = sid
            self.smsFallbackMethod = smsFallbackMethod
            self.smsFallbackUrl = smsFallbackUrl
            self.smsMethod = smsMethod
            self.smsStatusCallback = smsStatusCallback
            self.smsUrl = smsUrl
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.uri = uri
            self.voiceCallerIdLookup = voiceCallerIdLookup
            self.voiceFallbackMethod = voiceFallbackMethod
            self.voiceFallbackUrl = voiceFallbackUrl
            self.voiceMethod = voiceMethod
            self.voiceUrl = voiceUrl
            self.publicApplicationConnectEnabled = publicApplicationConnectEnabled
        }
    }
}

extension Twilio.Application.SmsFallbackMethod {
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

extension Twilio.Application.SmsMethod {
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

extension Twilio.Application.StatusCallbackMethod {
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

extension Twilio.Application.VoiceFallbackMethod {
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

extension Twilio.Application.VoiceMethod {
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

extension Twilio.Application {
    public enum SmsFallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Application {
    public enum SmsMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Application {
    public enum StatusCallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Application {
    public enum VoiceFallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Application {
    public enum VoiceMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
