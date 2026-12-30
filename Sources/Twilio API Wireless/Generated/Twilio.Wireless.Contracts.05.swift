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
public import Twilio_API_Wireless_Types

extension TwilioWirelessContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sims: Sims.Interface, Sendable {
        public protocol Interface {
            var dataSessions: TwilioWirelessContracts.API.V1.Sims.DataSessions { get }
            var usageRecords: TwilioWirelessContracts.API.V1.Sims.UsageRecords { get }
            func list(_ query: TwilioWirelessContracts.API.V1.Sims.Request.ListQuery) async throws(Twilio.Wireless.Failure) -> TwilioWirelessContracts.API.V1.Sims.Reply.List
            func get(simSid: String) async throws(Twilio.Wireless.Failure) -> Twilio.Wireless.Sim
            func update(simSid: String, _ request: TwilioWirelessContracts.API.V1.Sims.Request.Update) async throws(Twilio.Wireless.Failure) -> Twilio.Wireless.Sim
            func delete(simSid: String) async throws(Twilio.Wireless.Failure)
        }
    }
}

extension TwilioWirelessContracts.API.V1.Sims: HTTP.Interface {}

extension TwilioWirelessContracts.API.V1.Sims.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Sims"
        HTTP.Query.form(TwilioWirelessContracts.API.V1.Sims.Request.ListQuery.self)
    }
}

extension TwilioWirelessContracts.API.V1.Sims.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Sims"
        \.simSid
    }
}

extension TwilioWirelessContracts.API.V1.Sims.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Sims"
        \.simSid
        HTTP.Body.form(TwilioWirelessContracts.API.V1.Sims.Request.Update.self)
    }
}

extension TwilioWirelessContracts.API.V1.Sims.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Sims"
        \.simSid
    }
}

extension TwilioWirelessContracts.API.V1.Sims {
    public enum Request {}
}

extension TwilioWirelessContracts.API.V1.Sims.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioWirelessContracts.API.V1.Sims.Request.ListQuery.Status?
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
            status: TwilioWirelessContracts.API.V1.Sims.Request.ListQuery.Status? = nil,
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

extension TwilioWirelessContracts.API.V1.Sims.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("CallbackMethod")
        public var callbackMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.CallbackMethod?
        @Named("CallbackUrl")
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("RatePlan")
        public var ratePlan: String?
        @Named("Status")
        public var status: TwilioWirelessContracts.API.V1.Sims.Request.Update.Status?
        @Named("CommandsCallbackMethod")
        public var commandsCallbackMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.CommandsCallbackMethod?
        @Named("CommandsCallbackUrl")
        public var commandsCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsFallbackMethod")
        public var smsFallbackMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.SmsFallbackMethod?
        @Named("SmsFallbackUrl")
        public var smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsMethod")
        public var smsMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.SmsMethod?
        @Named("SmsUrl")
        public var smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceFallbackMethod")
        public var voiceFallbackMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.VoiceFallbackMethod?
        @Named("VoiceFallbackUrl")
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceMethod")
        public var voiceMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.VoiceMethod?
        @Named("VoiceUrl")
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("ResetStatus")
        public var resetStatus: String?
        @Named("AccountSid")
        public var accountSid: String?

        public init(
            uniqueName: String? = nil,
            callbackMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.CallbackMethod? = nil,
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            friendlyName: String? = nil,
            ratePlan: String? = nil,
            status: TwilioWirelessContracts.API.V1.Sims.Request.Update.Status? = nil,
            commandsCallbackMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.CommandsCallbackMethod? = nil,
            commandsCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsFallbackMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.SmsFallbackMethod? = nil,
            smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.SmsMethod? = nil,
            smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceFallbackMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.VoiceFallbackMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: TwilioWirelessContracts.API.V1.Sims.Request.Update.VoiceMethod? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            resetStatus: String? = nil,
            accountSid: String? = nil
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
            self.resetStatus = resetStatus
            self.accountSid = accountSid
        }
    }
}

extension TwilioWirelessContracts.API.V1.Sims {
    public enum Reply {}
}

extension TwilioWirelessContracts.API.V1.Sims.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var sims: [Twilio.Wireless.Sim]?
        public var meta: TwilioWirelessContracts.API.V1.Sims.Reply.List.Meta?

        public init(sims: [Twilio.Wireless.Sim]? = nil, meta: TwilioWirelessContracts.API.V1.Sims.Reply.List.Meta? = nil) {
            self.sims = sims
            self.meta = meta
        }
    }
}

extension TwilioWirelessContracts.API.V1.Sims.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioWirelessContracts.API.V1.Sims.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case ready
        case active
        case suspended
        case deactivated
        case canceled
        case scheduled
        case updating
    }
}

extension TwilioWirelessContracts.API.V1.Sims.Reply.List {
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

extension TwilioWirelessContracts.API.V1.Sims.Request.Update.CallbackMethod {
    public var description: String { rawValue }
}

extension TwilioWirelessContracts.API.V1.Sims.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioWirelessContracts.API.V1.Sims.Request.Update.CommandsCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioWirelessContracts.API.V1.Sims.Request.Update.SmsFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioWirelessContracts.API.V1.Sims.Request.Update.SmsMethod {
    public var description: String { rawValue }
}

extension TwilioWirelessContracts.API.V1.Sims.Request.Update.VoiceFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioWirelessContracts.API.V1.Sims.Request.Update.VoiceMethod {
    public var description: String { rawValue }
}

extension TwilioWirelessContracts.API.V1.Sims.Request.Update {
    public enum CallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioWirelessContracts.API.V1.Sims.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case ready
        case active
        case suspended
        case deactivated
        case canceled
        case scheduled
        case updating
    }
}

extension TwilioWirelessContracts.API.V1.Sims.Request.Update {
    public enum CommandsCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioWirelessContracts.API.V1.Sims.Request.Update {
    public enum SmsFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioWirelessContracts.API.V1.Sims.Request.Update {
    public enum SmsMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioWirelessContracts.API.V1.Sims.Request.Update {
    public enum VoiceFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioWirelessContracts.API.V1.Sims.Request.Update {
    public enum VoiceMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
