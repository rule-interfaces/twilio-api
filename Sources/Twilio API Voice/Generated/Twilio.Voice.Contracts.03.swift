public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Voice_Types

extension TwilioVoiceContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ByocTrunks: ByocTrunks.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioVoiceContracts.API.V1.ByocTrunks.Request.ListQuery) async throws(Twilio.Voice.Failure) -> TwilioVoiceContracts.API.V1.ByocTrunks.Reply.List
            func create(_ request: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create) async throws(Twilio.Voice.Failure) -> Twilio.Voice.ByocTrunk
            func get(sid: String) async throws(Twilio.Voice.Failure) -> Twilio.Voice.ByocTrunk
            func update(sid: String, _ request: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update) async throws(Twilio.Voice.Failure) -> Twilio.Voice.ByocTrunk
            func delete(sid: String) async throws(Twilio.Voice.Failure)
        }
    }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks: HTTP.Interface {}

extension TwilioVoiceContracts.API.V1.ByocTrunks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ByocTrunks"
        HTTP.Query.form(TwilioVoiceContracts.API.V1.ByocTrunks.Request.ListQuery.self)
    }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ByocTrunks"
        HTTP.Body.form(TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create.self)
    }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ByocTrunks"
        \.sid
    }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ByocTrunks"
        \.sid
        HTTP.Body.form(TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update.self)
    }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/ByocTrunks"
        \.sid
    }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks {
    public enum Request {}
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Request {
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

extension TwilioVoiceContracts.API.V1.ByocTrunks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("VoiceUrl")
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceMethod")
        public var voiceMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create.VoiceMethod?
        @Named("VoiceFallbackUrl")
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceFallbackMethod")
        public var voiceFallbackMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create.VoiceFallbackMethod?
        @Named("StatusCallbackUrl")
        public var statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create.StatusCallbackMethod?
        @Named("CnamLookupEnabled")
        public var cnamLookupEnabled: Bool?
        @Named("ConnectionPolicySid")
        public var connectionPolicySid: String?
        @Named("FromDomainSid")
        public var fromDomainSid: String?

        public init(
            friendlyName: String? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create.VoiceMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceFallbackMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create.VoiceFallbackMethod? = nil,
            statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create.StatusCallbackMethod? = nil,
            cnamLookupEnabled: Bool? = nil,
            connectionPolicySid: String? = nil,
            fromDomainSid: String? = nil
        ) {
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
        }
    }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("VoiceUrl")
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceMethod")
        public var voiceMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update.VoiceMethod?
        @Named("VoiceFallbackUrl")
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceFallbackMethod")
        public var voiceFallbackMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update.VoiceFallbackMethod?
        @Named("StatusCallbackUrl")
        public var statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update.StatusCallbackMethod?
        @Named("CnamLookupEnabled")
        public var cnamLookupEnabled: Bool?
        @Named("ConnectionPolicySid")
        public var connectionPolicySid: String?
        @Named("FromDomainSid")
        public var fromDomainSid: String?

        public init(
            friendlyName: String? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update.VoiceMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceFallbackMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update.VoiceFallbackMethod? = nil,
            statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update.StatusCallbackMethod? = nil,
            cnamLookupEnabled: Bool? = nil,
            connectionPolicySid: String? = nil,
            fromDomainSid: String? = nil
        ) {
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
        }
    }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks {
    public enum Reply {}
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var byocTrunks: [Twilio.Voice.ByocTrunk]?
        public var meta: TwilioVoiceContracts.API.V1.ByocTrunks.Reply.List.Meta?

        public init(byocTrunks: [Twilio.Voice.ByocTrunk]? = nil, meta: TwilioVoiceContracts.API.V1.ByocTrunks.Reply.List.Meta? = nil) {
            self.byocTrunks = byocTrunks
            self.meta = meta
        }
    }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var key: String?
        public var nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var pageSize: Int64?
        public var previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            key: String? = nil,
            nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.firstPageUrl = firstPageUrl
            self.key = key
            self.nextPageUrl = nextPageUrl
            self.page = page
            self.pageSize = pageSize
            self.previousPageUrl = previousPageUrl
            self.url = url
        }
    }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create.VoiceMethod {
    public var description: String { rawValue }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create.VoiceFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create {
    public enum VoiceMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create {
    public enum VoiceFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Request.Create {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update.VoiceMethod {
    public var description: String { rawValue }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update.VoiceFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update {
    public enum VoiceMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update {
    public enum VoiceFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioVoiceContracts.API.V1.ByocTrunks.Request.Update {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
