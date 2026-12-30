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
public import Twilio
public import Twilio_API_Types

extension TwilioContracts1.Accounts.IncomingPhoneNumbers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TollFree: TollFree.Interface, Sendable {
        public protocol Interface {
            func list(
                accountSid: String,
                _ query: TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.ListQuery
            ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Reply.List
            func create(accountSid: String, _ request: TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create) async throws(Twilio.Failure) -> Twilio.IncomingPhoneNumberTollFree
        }
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree: HTTP.Interface {}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "IncomingPhoneNumbers/TollFree.json"
        HTTP.Query.form(TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.ListQuery.self)
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "IncomingPhoneNumbers/TollFree.json"
        HTTP.Body.form(TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.self)
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree {
    public enum Request {}
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request {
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

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("PhoneNumber")
        public var phoneNumber: String
        @Named("ApiVersion")
        public var apiVersion: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("SmsApplicationSid")
        public var smsApplicationSid: String?
        @Named("SmsFallbackMethod")
        public var smsFallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.SmsFallbackMethod?
        @Named("SmsFallbackUrl")
        public var smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsMethod")
        public var smsMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.SmsMethod?
        @Named("SmsUrl")
        public var smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.StatusCallbackMethod?
        @Named("VoiceApplicationSid")
        public var voiceApplicationSid: String?
        @Named("VoiceCallerIdLookup")
        public var voiceCallerIdLookup: Bool?
        @Named("VoiceFallbackMethod")
        public var voiceFallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.VoiceFallbackMethod?
        @Named("VoiceFallbackUrl")
        public var voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("VoiceMethod")
        public var voiceMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.VoiceMethod?
        @Named("VoiceUrl")
        public var voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("IdentitySid")
        public var identitySid: String?
        @Named("AddressSid")
        public var addressSid: String?
        @Named("EmergencyStatus")
        public var emergencyStatus: TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.EmergencyStatus?
        @Named("EmergencyAddressSid")
        public var emergencyAddressSid: String?
        @Named("TrunkSid")
        public var trunkSid: String?
        @Named("VoiceReceiveMode")
        public var voiceReceiveMode: TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.VoiceReceiveMode?
        @Named("BundleSid")
        public var bundleSid: String?

        public init(
            phoneNumber: String,
            apiVersion: String? = nil,
            friendlyName: String? = nil,
            smsApplicationSid: String? = nil,
            smsFallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.SmsFallbackMethod? = nil,
            smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.SmsMethod? = nil,
            smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.StatusCallbackMethod? = nil,
            voiceApplicationSid: String? = nil,
            voiceCallerIdLookup: Bool? = nil,
            voiceFallbackMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.VoiceFallbackMethod? = nil,
            voiceFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            voiceMethod: TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.VoiceMethod? = nil,
            voiceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            identitySid: String? = nil,
            addressSid: String? = nil,
            emergencyStatus: TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.EmergencyStatus? = nil,
            emergencyAddressSid: String? = nil,
            trunkSid: String? = nil,
            voiceReceiveMode: TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.VoiceReceiveMode? = nil,
            bundleSid: String? = nil
        ) {
            self.phoneNumber = phoneNumber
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
            self.identitySid = identitySid
            self.addressSid = addressSid
            self.emergencyStatus = emergencyStatus
            self.emergencyAddressSid = emergencyAddressSid
            self.trunkSid = trunkSid
            self.voiceReceiveMode = voiceReceiveMode
            self.bundleSid = bundleSid
        }
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree {
    public enum Reply {}
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Reply {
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
        public var incomingPhoneNumbers: [Twilio.IncomingPhoneNumberTollFree]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            incomingPhoneNumbers: [Twilio.IncomingPhoneNumberTollFree]? = nil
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

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.SmsFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.SmsMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.VoiceFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.VoiceMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.EmergencyStatus {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create.VoiceReceiveMode {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create {
    public enum SmsFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create {
    public enum SmsMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create {
    public enum VoiceFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create {
    public enum VoiceMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create {
    public enum EmergencyStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active = "Active"
        case inactive = "Inactive"
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.TollFree.Request.Create {
    public enum VoiceReceiveMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case voice
        case fax
    }
}
