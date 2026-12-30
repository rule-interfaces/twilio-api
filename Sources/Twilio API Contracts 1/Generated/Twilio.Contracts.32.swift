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
    public struct IncomingPhoneNumbers: IncomingPhoneNumbers.Interface, Sendable {
        public protocol Interface {
            var assignedAddOns: TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns { get }
            var local: TwilioContracts1.Accounts.IncomingPhoneNumbers.Local { get }
            var mobile: TwilioContracts1.Accounts.IncomingPhoneNumbers.Mobile { get }
            var tollFree: TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree { get }
            func get(accountSid: String, resourceSid: String) async throws(Twilio.Failure) -> Twilio.IncomingPhoneNumber
            func update(accountSid: String, resourceSid: String, _ request: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update) async throws(Twilio.Failure) -> Twilio.IncomingPhoneNumber
            func delete(accountSid: String, resourceSid: String) async throws(Twilio.Failure)
            func list(
                accountSid: String,
                _ query: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.ListQuery
            ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.IncomingPhoneNumbers.Reply.List
            func create(accountSid: String, _ request: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create) async throws(Twilio.Failure) -> Twilio.IncomingPhoneNumber
        }
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers: HTTP.Interface {}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "IncomingPhoneNumbers.json"
        HTTP.Query.form(TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.ListQuery.self)
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "IncomingPhoneNumbers.json"
        HTTP.Body.form(TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.self)
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "2010-04-01/Accounts/{}/IncomingPhoneNumbers/Local.json",
            "2010-04-01/Accounts/{}/IncomingPhoneNumbers/Mobile.json",
            "2010-04-01/Accounts/{}/IncomingPhoneNumbers/TollFree.json"
        )
        "2010-04-01/Accounts"
        \.accountSid
        "IncomingPhoneNumbers"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except(
            "2010-04-01/Accounts/{}/IncomingPhoneNumbers/Local.json",
            "2010-04-01/Accounts/{}/IncomingPhoneNumbers/Mobile.json",
            "2010-04-01/Accounts/{}/IncomingPhoneNumbers/TollFree.json"
        )
        "2010-04-01/Accounts"
        \.accountSid
        "IncomingPhoneNumbers"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.self)
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "IncomingPhoneNumbers"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers {
    public enum Request {}
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Beta")
        public var beta: Bool?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("PhoneNumber")
        public var phoneNumber: String?
        @Named("Origin")
        public var origin: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(beta: Bool? = nil, friendlyName: String? = nil, phoneNumber: String? = nil, origin: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.beta = beta
            self.friendlyName = friendlyName
            self.phoneNumber = phoneNumber
            self.origin = origin
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("ApiVersion")
        public var apiVersion: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("SmsApplicationSid")
        public var smsApplicationSid: String?
        @Named("SmsFallbackMethod")
        public var smsFallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.SmsFallbackMethod?
        @Named("SmsFallbackUrl")
        public var smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsMethod")
        public var smsMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.SmsMethod?
        @Named("SmsUrl")
        public var smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.StatusCallbackMethod?
        @Named("VoiceApplicationSid")
        public var voiceApplicationSid: String?
        @Named("VoiceCallerIdLookup")
        public var voiceCallerIdLookup: Bool?
        @Named("VoiceFallbackMethod")
        public var voiceFallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.VoiceFallbackMethod?
        @Named("VoiceFallbackUrl")
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceMethod")
        public var voiceMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.VoiceMethod?
        @Named("VoiceUrl")
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("EmergencyStatus")
        public var emergencyStatus: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.EmergencyStatus?
        @Named("EmergencyAddressSid")
        public var emergencyAddressSid: String?
        @Named("TrunkSid")
        public var trunkSid: String?
        @Named("IdentitySid")
        public var identitySid: String?
        @Named("AddressSid")
        public var addressSid: String?
        @Named("VoiceReceiveMode")
        public var voiceReceiveMode: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.VoiceReceiveMode?
        @Named("BundleSid")
        public var bundleSid: String?
        @Named("PhoneNumber")
        public var phoneNumber: String?
        @Named("AreaCode")
        public var areaCode: String?

        public init(
            apiVersion: String? = nil,
            friendlyName: String? = nil,
            smsApplicationSid: String? = nil,
            smsFallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.SmsFallbackMethod? = nil,
            smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.SmsMethod? = nil,
            smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.StatusCallbackMethod? = nil,
            voiceApplicationSid: String? = nil,
            voiceCallerIdLookup: Bool? = nil,
            voiceFallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.VoiceFallbackMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.VoiceMethod? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            emergencyStatus: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.EmergencyStatus? = nil,
            emergencyAddressSid: String? = nil,
            trunkSid: String? = nil,
            identitySid: String? = nil,
            addressSid: String? = nil,
            voiceReceiveMode: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.VoiceReceiveMode? = nil,
            bundleSid: String? = nil,
            phoneNumber: String? = nil,
            areaCode: String? = nil
        ) {
            self.apiVersion = apiVersion
            self.friendlyName = friendlyName
            self.smsApplicationSid = smsApplicationSid
            self.smsFallbackMethod = smsFallbackMethod
            self.smsFallbackUrl = smsFallbackUrl
            self.smsMethod = smsMethod
            self.smsUrl = smsUrl
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.voiceApplicationSid = voiceApplicationSid
            self.voiceCallerIdLookup = voiceCallerIdLookup
            self.voiceFallbackMethod = voiceFallbackMethod
            self.voiceFallbackUrl = voiceFallbackUrl
            self.voiceMethod = voiceMethod
            self.voiceUrl = voiceUrl
            self.emergencyStatus = emergencyStatus
            self.emergencyAddressSid = emergencyAddressSid
            self.trunkSid = trunkSid
            self.identitySid = identitySid
            self.addressSid = addressSid
            self.voiceReceiveMode = voiceReceiveMode
            self.bundleSid = bundleSid
            self.phoneNumber = phoneNumber
            self.areaCode = areaCode
        }
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("AccountSid")
        public var accountSid: String?
        @Named("ApiVersion")
        public var apiVersion: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("SmsApplicationSid")
        public var smsApplicationSid: String?
        @Named("SmsFallbackMethod")
        public var smsFallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.SmsFallbackMethod?
        @Named("SmsFallbackUrl")
        public var smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsMethod")
        public var smsMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.SmsMethod?
        @Named("SmsUrl")
        public var smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.StatusCallbackMethod?
        @Named("VoiceApplicationSid")
        public var voiceApplicationSid: String?
        @Named("VoiceCallerIdLookup")
        public var voiceCallerIdLookup: Bool?
        @Named("VoiceFallbackMethod")
        public var voiceFallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.VoiceFallbackMethod?
        @Named("VoiceFallbackUrl")
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceMethod")
        public var voiceMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.VoiceMethod?
        @Named("VoiceUrl")
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("EmergencyStatus")
        public var emergencyStatus: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.EmergencyStatus?
        @Named("EmergencyAddressSid")
        public var emergencyAddressSid: String?
        @Named("TrunkSid")
        public var trunkSid: String?
        @Named("VoiceReceiveMode")
        public var voiceReceiveMode: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.VoiceReceiveMode?
        @Named("IdentitySid")
        public var identitySid: String?
        @Named("AddressSid")
        public var addressSid: String?
        @Named("BundleSid")
        public var bundleSid: String?

        public init(
            accountSid: String? = nil,
            apiVersion: String? = nil,
            friendlyName: String? = nil,
            smsApplicationSid: String? = nil,
            smsFallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.SmsFallbackMethod? = nil,
            smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.SmsMethod? = nil,
            smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.StatusCallbackMethod? = nil,
            voiceApplicationSid: String? = nil,
            voiceCallerIdLookup: Bool? = nil,
            voiceFallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.VoiceFallbackMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.VoiceMethod? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            emergencyStatus: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.EmergencyStatus? = nil,
            emergencyAddressSid: String? = nil,
            trunkSid: String? = nil,
            voiceReceiveMode: TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.VoiceReceiveMode? = nil,
            identitySid: String? = nil,
            addressSid: String? = nil,
            bundleSid: String? = nil
        ) {
            self.accountSid = accountSid
            self.apiVersion = apiVersion
            self.friendlyName = friendlyName
            self.smsApplicationSid = smsApplicationSid
            self.smsFallbackMethod = smsFallbackMethod
            self.smsFallbackUrl = smsFallbackUrl
            self.smsMethod = smsMethod
            self.smsUrl = smsUrl
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.voiceApplicationSid = voiceApplicationSid
            self.voiceCallerIdLookup = voiceCallerIdLookup
            self.voiceFallbackMethod = voiceFallbackMethod
            self.voiceFallbackUrl = voiceFallbackUrl
            self.voiceMethod = voiceMethod
            self.voiceUrl = voiceUrl
            self.emergencyStatus = emergencyStatus
            self.emergencyAddressSid = emergencyAddressSid
            self.trunkSid = trunkSid
            self.voiceReceiveMode = voiceReceiveMode
            self.identitySid = identitySid
            self.addressSid = addressSid
            self.bundleSid = bundleSid
        }
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers {
    public enum Reply {}
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Reply {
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
        public var incomingPhoneNumbers: [Twilio.IncomingPhoneNumber]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            incomingPhoneNumbers: [Twilio.IncomingPhoneNumber]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.incomingPhoneNumbers = incomingPhoneNumbers
        }
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.SmsFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.SmsMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.VoiceFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.VoiceMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.EmergencyStatus {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create.VoiceReceiveMode {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create {
    public enum SmsFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create {
    public enum SmsMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create {
    public enum VoiceFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create {
    public enum VoiceMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create {
    public enum EmergencyStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active = "Active"
        case inactive = "Inactive"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Create {
    public enum VoiceReceiveMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case voice
        case fax
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.SmsFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.SmsMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.VoiceFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.VoiceMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.EmergencyStatus {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update.VoiceReceiveMode {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update {
    public enum SmsFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update {
    public enum SmsMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update {
    public enum VoiceFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update {
    public enum VoiceMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update {
    public enum EmergencyStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active = "Active"
        case inactive = "Inactive"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.Request.Update {
    public enum VoiceReceiveMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case voice
        case fax
    }
}
