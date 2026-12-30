public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio
public import Twilio_API_Types

extension TwilioContracts2.Accounts.SIP {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var auth: TwilioContracts2.Accounts.SIP.Domains.Auth { get }
            var credentialListMappings: TwilioContracts2.Accounts.SIP.Domains.CredentialListMappings { get }
            var ipAccessControlListMappings: TwilioContracts2.Accounts.SIP.Domains.IpAccessControlListMappings { get }
            func get(accountSid: String, domainSid: String) async throws(Twilio.Failure) -> Twilio.SipDomain
            func update(accountSid: String, domainSid: String, _ request: TwilioContracts2.Accounts.SIP.Domains.Request.Update) async throws(Twilio.Failure) -> Twilio.SipDomain
            func delete(accountSid: String, domainSid: String) async throws(Twilio.Failure)
            func list(accountSid: String, _ query: TwilioContracts2.Accounts.SIP.Domains.Request.ListQuery) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.SIP.Domains.Reply.List
            func create(accountSid: String, _ request: TwilioContracts2.Accounts.SIP.Domains.Request.Create) async throws(Twilio.Failure) -> Twilio.SipDomain
        }
    }
}

extension TwilioContracts2.Accounts.SIP.Domains: HTTP.Interface {}

extension TwilioContracts2.Accounts.SIP.Domains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/Domains.json"
        HTTP.Query.form(TwilioContracts2.Accounts.SIP.Domains.Request.ListQuery.self)
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/Domains.json"
        HTTP.Body.form(TwilioContracts2.Accounts.SIP.Domains.Request.Create.self)
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/Domains"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/Domains"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts2.Accounts.SIP.Domains.Request.Update.self)
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/Domains"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.SIP.Domains {
    public enum Request {}
}

extension TwilioContracts2.Accounts.SIP.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("DomainName")
        public var domainName: String
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("VoiceUrl")
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceMethod")
        public var voiceMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Create.VoiceMethod?
        @Named("VoiceFallbackUrl")
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceFallbackMethod")
        public var voiceFallbackMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Create.VoiceFallbackMethod?
        @Named("VoiceStatusCallbackUrl")
        public var voiceStatusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceStatusCallbackMethod")
        public var voiceStatusCallbackMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Create.VoiceStatusCallbackMethod?
        @Named("SipRegistration")
        public var sipRegistration: Bool?
        @Named("EmergencyCallingEnabled")
        public var emergencyCallingEnabled: Bool?
        @Named("Secure")
        public var secure: Bool?
        @Named("ByocTrunkSid")
        public var byocTrunkSid: String?
        @Named("EmergencyCallerSid")
        public var emergencyCallerSid: String?

        public init(
            domainName: String,
            friendlyName: String? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Create.VoiceMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceFallbackMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Create.VoiceFallbackMethod? = nil,
            voiceStatusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceStatusCallbackMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Create.VoiceStatusCallbackMethod? = nil,
            sipRegistration: Bool? = nil,
            emergencyCallingEnabled: Bool? = nil,
            secure: Bool? = nil,
            byocTrunkSid: String? = nil,
            emergencyCallerSid: String? = nil
        ) {
            self.domainName = domainName
            self.friendlyName = friendlyName
            self.voiceUrl = voiceUrl
            self.voiceMethod = voiceMethod
            self.voiceFallbackUrl = voiceFallbackUrl
            self.voiceFallbackMethod = voiceFallbackMethod
            self.voiceStatusCallbackUrl = voiceStatusCallbackUrl
            self.voiceStatusCallbackMethod = voiceStatusCallbackMethod
            self.sipRegistration = sipRegistration
            self.emergencyCallingEnabled = emergencyCallingEnabled
            self.secure = secure
            self.byocTrunkSid = byocTrunkSid
            self.emergencyCallerSid = emergencyCallerSid
        }
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("VoiceFallbackMethod")
        public var voiceFallbackMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Update.VoiceFallbackMethod?
        @Named("VoiceFallbackUrl")
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceMethod")
        public var voiceMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Update.VoiceMethod?
        @Named("VoiceStatusCallbackMethod")
        public var voiceStatusCallbackMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Update.VoiceStatusCallbackMethod?
        @Named("VoiceStatusCallbackUrl")
        public var voiceStatusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceUrl")
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SipRegistration")
        public var sipRegistration: Bool?
        @Named("DomainName")
        public var domainName: String?
        @Named("EmergencyCallingEnabled")
        public var emergencyCallingEnabled: Bool?
        @Named("Secure")
        public var secure: Bool?
        @Named("ByocTrunkSid")
        public var byocTrunkSid: String?
        @Named("EmergencyCallerSid")
        public var emergencyCallerSid: String?

        public init(
            friendlyName: String? = nil,
            voiceFallbackMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Update.VoiceFallbackMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Update.VoiceMethod? = nil,
            voiceStatusCallbackMethod: TwilioContracts2.Accounts.SIP.Domains.Request.Update.VoiceStatusCallbackMethod? = nil,
            voiceStatusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            sipRegistration: Bool? = nil,
            domainName: String? = nil,
            emergencyCallingEnabled: Bool? = nil,
            secure: Bool? = nil,
            byocTrunkSid: String? = nil,
            emergencyCallerSid: String? = nil
        ) {
            self.friendlyName = friendlyName
            self.voiceFallbackMethod = voiceFallbackMethod
            self.voiceFallbackUrl = voiceFallbackUrl
            self.voiceMethod = voiceMethod
            self.voiceStatusCallbackMethod = voiceStatusCallbackMethod
            self.voiceStatusCallbackUrl = voiceStatusCallbackUrl
            self.voiceUrl = voiceUrl
            self.sipRegistration = sipRegistration
            self.domainName = domainName
            self.emergencyCallingEnabled = emergencyCallingEnabled
            self.secure = secure
            self.byocTrunkSid = byocTrunkSid
            self.emergencyCallerSid = emergencyCallerSid
        }
    }
}

extension TwilioContracts2.Accounts.SIP.Domains {
    public enum Reply {}
}

extension TwilioContracts2.Accounts.SIP.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var end: Int64?
        public var firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var pageSize: Int64?
        public var previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var start: Int64?
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var domains: [Twilio.SipDomain]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            domains: [Twilio.SipDomain]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.domains = domains
        }
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Request.Create.VoiceMethod {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.SIP.Domains.Request.Create.VoiceFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.SIP.Domains.Request.Create.VoiceStatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.SIP.Domains.Request.Create {
    public enum VoiceMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Request.Create {
    public enum VoiceFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Request.Create {
    public enum VoiceStatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Request.Update.VoiceFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.SIP.Domains.Request.Update.VoiceMethod {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.SIP.Domains.Request.Update.VoiceStatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.SIP.Domains.Request.Update {
    public enum VoiceFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Request.Update {
    public enum VoiceMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Request.Update {
    public enum VoiceStatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
