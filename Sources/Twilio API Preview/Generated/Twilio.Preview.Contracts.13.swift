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
public import Twilio_API_Preview_Types

extension TwilioPreviewContracts.API.Wireless {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sims: Sims.Interface, Sendable {
        public protocol Interface {
            var usage: TwilioPreviewContracts.API.Wireless.Sims.Usage { get }
            func list(_ query: TwilioPreviewContracts.API.Wireless.Sims.Request.ListQuery) async throws(Twilio.Preview.Failure) -> TwilioPreviewContracts.API.Wireless.Sims.Reply.List
            func get(simSid: String) async throws(Twilio.Preview.Failure) -> Twilio.Preview.WirelessSim
            func update(simSid: String, _ request: TwilioPreviewContracts.API.Wireless.Sims.Request.Update) async throws(Twilio.Preview.Failure) -> Twilio.Preview.WirelessSim
        }
    }
}

extension TwilioPreviewContracts.API.Wireless.Sims: HTTP.Interface {}

extension TwilioPreviewContracts.API.Wireless.Sims.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "wireless/Sims"
        HTTP.Query.form(TwilioPreviewContracts.API.Wireless.Sims.Request.ListQuery.self)
    }
}

extension TwilioPreviewContracts.API.Wireless.Sims.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "wireless/Sims"
        \.simSid
    }
}

extension TwilioPreviewContracts.API.Wireless.Sims.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "wireless/Sims"
        \.simSid
        HTTP.Body.form(TwilioPreviewContracts.API.Wireless.Sims.Request.Update.self)
    }
}

extension TwilioPreviewContracts.API.Wireless.Sims {
    public enum Request {}
}

extension TwilioPreviewContracts.API.Wireless.Sims.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: String?
        @Named("Iccid")
        public var iccid: String?
        @Named("RatePlan")
        public var ratePlan: String?
        @Named("EId")
        public var eid: String?
        @Named("SimRegistrationCode")
        public var simRegistrationCode: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            status: String? = nil,
            iccid: String? = nil,
            ratePlan: String? = nil,
            eid: String? = nil,
            simRegistrationCode: String? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.status = status
            self.iccid = iccid
            self.ratePlan = ratePlan
            self.eid = eid
            self.simRegistrationCode = simRegistrationCode
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioPreviewContracts.API.Wireless.Sims.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("CallbackMethod")
        public var callbackMethod: String?
        @Named("CallbackUrl")
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("RatePlan")
        public var ratePlan: String?
        @Named("Status")
        public var status: String?
        @Named("CommandsCallbackMethod")
        public var commandsCallbackMethod: TwilioPreviewContracts.API.Wireless.Sims.Request.Update.CommandsCallbackMethod?
        @Named("CommandsCallbackUrl")
        public var commandsCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsFallbackMethod")
        public var smsFallbackMethod: TwilioPreviewContracts.API.Wireless.Sims.Request.Update.SmsFallbackMethod?
        @Named("SmsFallbackUrl")
        public var smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsMethod")
        public var smsMethod: TwilioPreviewContracts.API.Wireless.Sims.Request.Update.SmsMethod?
        @Named("SmsUrl")
        public var smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceFallbackMethod")
        public var voiceFallbackMethod: TwilioPreviewContracts.API.Wireless.Sims.Request.Update.VoiceFallbackMethod?
        @Named("VoiceFallbackUrl")
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceMethod")
        public var voiceMethod: TwilioPreviewContracts.API.Wireless.Sims.Request.Update.VoiceMethod?
        @Named("VoiceUrl")
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            uniqueName: String? = nil,
            callbackMethod: String? = nil,
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            friendlyName: String? = nil,
            ratePlan: String? = nil,
            status: String? = nil,
            commandsCallbackMethod: TwilioPreviewContracts.API.Wireless.Sims.Request.Update.CommandsCallbackMethod? = nil,
            commandsCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsFallbackMethod: TwilioPreviewContracts.API.Wireless.Sims.Request.Update.SmsFallbackMethod? = nil,
            smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsMethod: TwilioPreviewContracts.API.Wireless.Sims.Request.Update.SmsMethod? = nil,
            smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceFallbackMethod: TwilioPreviewContracts.API.Wireless.Sims.Request.Update.VoiceFallbackMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: TwilioPreviewContracts.API.Wireless.Sims.Request.Update.VoiceMethod? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.uniqueName = uniqueName
            self.callbackMethod = callbackMethod
            self.callbackUrl = callbackUrl
            self.friendlyName = friendlyName
            self.ratePlan = ratePlan
            self.status = status
            self.commandsCallbackMethod = commandsCallbackMethod
            self.commandsCallbackUrl = commandsCallbackUrl
            self.smsFallbackMethod = smsFallbackMethod
            self.smsFallbackUrl = smsFallbackUrl
            self.smsMethod = smsMethod
            self.smsUrl = smsUrl
            self.voiceFallbackMethod = voiceFallbackMethod
            self.voiceFallbackUrl = voiceFallbackUrl
            self.voiceMethod = voiceMethod
            self.voiceUrl = voiceUrl
        }
    }
}

extension TwilioPreviewContracts.API.Wireless.Sims {
    public enum Reply {}
}

extension TwilioPreviewContracts.API.Wireless.Sims.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var sims: [Twilio.Preview.WirelessSim]?
        public var meta: TwilioPreviewContracts.API.Wireless.Sims.Reply.List.Meta?

        public init(sims: [Twilio.Preview.WirelessSim]? = nil, meta: TwilioPreviewContracts.API.Wireless.Sims.Reply.List.Meta? = nil) {
            self.sims = sims
            self.meta = meta
        }
    }
}

extension TwilioPreviewContracts.API.Wireless.Sims.Reply.List {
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

extension TwilioPreviewContracts.API.Wireless.Sims.Request.Update.CommandsCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioPreviewContracts.API.Wireless.Sims.Request.Update.SmsFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioPreviewContracts.API.Wireless.Sims.Request.Update.SmsMethod {
    public var description: String { rawValue }
}

extension TwilioPreviewContracts.API.Wireless.Sims.Request.Update.VoiceFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioPreviewContracts.API.Wireless.Sims.Request.Update.VoiceMethod {
    public var description: String { rawValue }
}

extension TwilioPreviewContracts.API.Wireless.Sims.Request.Update {
    public enum CommandsCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioPreviewContracts.API.Wireless.Sims.Request.Update {
    public enum SmsFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioPreviewContracts.API.Wireless.Sims.Request.Update {
    public enum SmsMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioPreviewContracts.API.Wireless.Sims.Request.Update {
    public enum VoiceFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioPreviewContracts.API.Wireless.Sims.Request.Update {
    public enum VoiceMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
