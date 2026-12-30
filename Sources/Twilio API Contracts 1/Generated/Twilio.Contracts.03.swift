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

extension TwilioContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Applications: Applications.Interface, Sendable {
        public protocol Interface {
            func get(accountSid: String, sid: String) async throws(Twilio.Failure) -> Twilio.Application
            func update(accountSid: String, sid: String, _ request: TwilioContracts1.Accounts.Applications.Request.Update) async throws(Twilio.Failure) -> Twilio.Application
            func delete(accountSid: String, sid: String) async throws(Twilio.Failure)
            func list(accountSid: String, _ query: TwilioContracts1.Accounts.Applications.Request.ListQuery) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Applications.Reply.List
            func create(accountSid: String, _ request: TwilioContracts1.Accounts.Applications.Request.Create) async throws(Twilio.Failure) -> Twilio.Application
        }
    }
}

extension TwilioContracts1.Accounts.Applications: HTTP.Interface {}

extension TwilioContracts1.Accounts.Applications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Applications.json"
        HTTP.Query.form(TwilioContracts1.Accounts.Applications.Request.ListQuery.self)
    }
}

extension TwilioContracts1.Accounts.Applications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Applications.json"
        HTTP.Body.form(TwilioContracts1.Accounts.Applications.Request.Create.self)
    }
}

extension TwilioContracts1.Accounts.Applications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Applications"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.Applications.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Applications"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts1.Accounts.Applications.Request.Update.self)
    }
}

extension TwilioContracts1.Accounts.Applications.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "Applications"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.Applications {
    public enum Request {}
}

extension TwilioContracts1.Accounts.Applications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(friendlyName: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.friendlyName = friendlyName
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts1.Accounts.Applications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("ApiVersion")
        public var apiVersion: String?
        @Named("VoiceUrl")
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceMethod")
        public var voiceMethod: TwilioContracts1.Accounts.Applications.Request.Create.VoiceMethod?
        @Named("VoiceFallbackUrl")
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceFallbackMethod")
        public var voiceFallbackMethod: TwilioContracts1.Accounts.Applications.Request.Create.VoiceFallbackMethod?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioContracts1.Accounts.Applications.Request.Create.StatusCallbackMethod?
        @Named("VoiceCallerIdLookup")
        public var voiceCallerIdLookup: Bool?
        @Named("SmsUrl")
        public var smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsMethod")
        public var smsMethod: TwilioContracts1.Accounts.Applications.Request.Create.SmsMethod?
        @Named("SmsFallbackUrl")
        public var smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsFallbackMethod")
        public var smsFallbackMethod: TwilioContracts1.Accounts.Applications.Request.Create.SmsFallbackMethod?
        @Named("SmsStatusCallback")
        public var smsStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("MessageStatusCallback")
        public var messageStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("PublicApplicationConnectEnabled")
        public var publicApplicationConnectEnabled: Bool?

        public init(
            apiVersion: String? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: TwilioContracts1.Accounts.Applications.Request.Create.VoiceMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceFallbackMethod: TwilioContracts1.Accounts.Applications.Request.Create.VoiceFallbackMethod? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioContracts1.Accounts.Applications.Request.Create.StatusCallbackMethod? = nil,
            voiceCallerIdLookup: Bool? = nil,
            smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsMethod: TwilioContracts1.Accounts.Applications.Request.Create.SmsMethod? = nil,
            smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsFallbackMethod: TwilioContracts1.Accounts.Applications.Request.Create.SmsFallbackMethod? = nil,
            smsStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            messageStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            friendlyName: String? = nil,
            publicApplicationConnectEnabled: Bool? = nil
        ) {
            self.apiVersion = apiVersion
            self.voiceUrl = voiceUrl
            self.voiceMethod = voiceMethod
            self.voiceFallbackUrl = voiceFallbackUrl
            self.voiceFallbackMethod = voiceFallbackMethod
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.voiceCallerIdLookup = voiceCallerIdLookup
            self.smsUrl = smsUrl
            self.smsMethod = smsMethod
            self.smsFallbackUrl = smsFallbackUrl
            self.smsFallbackMethod = smsFallbackMethod
            self.smsStatusCallback = smsStatusCallback
            self.messageStatusCallback = messageStatusCallback
            self.friendlyName = friendlyName
            self.publicApplicationConnectEnabled = publicApplicationConnectEnabled
        }
    }
}

extension TwilioContracts1.Accounts.Applications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("ApiVersion")
        public var apiVersion: String?
        @Named("VoiceUrl")
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceMethod")
        public var voiceMethod: TwilioContracts1.Accounts.Applications.Request.Update.VoiceMethod?
        @Named("VoiceFallbackUrl")
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceFallbackMethod")
        public var voiceFallbackMethod: TwilioContracts1.Accounts.Applications.Request.Update.VoiceFallbackMethod?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioContracts1.Accounts.Applications.Request.Update.StatusCallbackMethod?
        @Named("VoiceCallerIdLookup")
        public var voiceCallerIdLookup: Bool?
        @Named("SmsUrl")
        public var smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsMethod")
        public var smsMethod: TwilioContracts1.Accounts.Applications.Request.Update.SmsMethod?
        @Named("SmsFallbackUrl")
        public var smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsFallbackMethod")
        public var smsFallbackMethod: TwilioContracts1.Accounts.Applications.Request.Update.SmsFallbackMethod?
        @Named("SmsStatusCallback")
        public var smsStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("MessageStatusCallback")
        public var messageStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("PublicApplicationConnectEnabled")
        public var publicApplicationConnectEnabled: Bool?

        public init(
            friendlyName: String? = nil,
            apiVersion: String? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: TwilioContracts1.Accounts.Applications.Request.Update.VoiceMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceFallbackMethod: TwilioContracts1.Accounts.Applications.Request.Update.VoiceFallbackMethod? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioContracts1.Accounts.Applications.Request.Update.StatusCallbackMethod? = nil,
            voiceCallerIdLookup: Bool? = nil,
            smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsMethod: TwilioContracts1.Accounts.Applications.Request.Update.SmsMethod? = nil,
            smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsFallbackMethod: TwilioContracts1.Accounts.Applications.Request.Update.SmsFallbackMethod? = nil,
            smsStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            messageStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            publicApplicationConnectEnabled: Bool? = nil
        ) {
            self.friendlyName = friendlyName
            self.apiVersion = apiVersion
            self.voiceUrl = voiceUrl
            self.voiceMethod = voiceMethod
            self.voiceFallbackUrl = voiceFallbackUrl
            self.voiceFallbackMethod = voiceFallbackMethod
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.voiceCallerIdLookup = voiceCallerIdLookup
            self.smsUrl = smsUrl
            self.smsMethod = smsMethod
            self.smsFallbackUrl = smsFallbackUrl
            self.smsFallbackMethod = smsFallbackMethod
            self.smsStatusCallback = smsStatusCallback
            self.messageStatusCallback = messageStatusCallback
            self.publicApplicationConnectEnabled = publicApplicationConnectEnabled
        }
    }
}

extension TwilioContracts1.Accounts.Applications {
    public enum Reply {}
}

extension TwilioContracts1.Accounts.Applications.Reply {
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
        public var applications: [Twilio.Application]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            applications: [Twilio.Application]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.applications = applications
        }
    }
}

extension TwilioContracts1.Accounts.Applications.Request.Create.VoiceMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Applications.Request.Create.VoiceFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Applications.Request.Create.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Applications.Request.Create.SmsMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Applications.Request.Create.SmsFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Applications.Request.Create {
    public enum VoiceMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Applications.Request.Create {
    public enum VoiceFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Applications.Request.Create {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Applications.Request.Create {
    public enum SmsMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Applications.Request.Create {
    public enum SmsFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Applications.Request.Update.VoiceMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Applications.Request.Update.VoiceFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Applications.Request.Update.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Applications.Request.Update.SmsMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Applications.Request.Update.SmsFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Applications.Request.Update {
    public enum VoiceMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Applications.Request.Update {
    public enum VoiceFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Applications.Request.Update {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Applications.Request.Update {
    public enum SmsMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Applications.Request.Update {
    public enum SmsFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
