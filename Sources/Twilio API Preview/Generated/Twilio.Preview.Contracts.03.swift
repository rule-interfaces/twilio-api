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

extension TwilioPreviewContracts.API.HostedNumbers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HostedNumberOrders: HostedNumberOrders.Interface, Sendable {
        public protocol Interface {
            func get(sid: String) async throws(Twilio.Preview.Failure) -> Twilio.Preview.HostedNumbersHostedNumberOrder
            func update(
                sid: String,
                _ request: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Update
            ) async throws(Twilio.Preview.Failure) -> Twilio.Preview.HostedNumbersHostedNumberOrder
            func delete(sid: String) async throws(Twilio.Preview.Failure)
            func list(
                _ query: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.ListQuery
            ) async throws(Twilio.Preview.Failure) -> TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Reply.List
            func create(_ request: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create) async throws(Twilio.Preview.Failure) -> Twilio.Preview.HostedNumbersHostedNumberOrder
        }
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders: HTTP.Interface {}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "HostedNumbers/HostedNumberOrders"
        \.sid
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "HostedNumbers/HostedNumberOrders"
        \.sid
        HTTP.Body.form(TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Update.self)
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "HostedNumbers/HostedNumberOrders"
        \.sid
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "HostedNumbers/HostedNumberOrders"
        HTTP.Query.form(TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.ListQuery.self)
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "HostedNumbers/HostedNumberOrders"
        HTTP.Body.form(TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create.self)
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders {
    public enum Request {}
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("Email")
        public var email: String?
        @Named("CcEmails")
        public var ccEmails: [String]?
        @Named("Status")
        public var status: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Update.Status?
        @Named("VerificationCode")
        public var verificationCode: String?
        @Named("VerificationType")
        public var verificationType: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Update.VerificationType?
        @Named("VerificationDocumentSid")
        public var verificationDocumentSid: String?
        @Named("Extension")
        public var `extension`: String?
        @Named("CallDelay")
        public var callDelay: Int64?

        public init(
            friendlyName: String? = nil,
            uniqueName: String? = nil,
            email: String? = nil,
            ccEmails: [String]? = nil,
            status: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Update.Status? = nil,
            verificationCode: String? = nil,
            verificationType: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Update.VerificationType? = nil,
            verificationDocumentSid: String? = nil,
            extension: String? = nil,
            callDelay: Int64? = nil
        ) {
            self.friendlyName = friendlyName
            self.uniqueName = uniqueName
            self.email = email
            self.ccEmails = ccEmails
            self.status = status
            self.verificationCode = verificationCode
            self.verificationType = verificationType
            self.verificationDocumentSid = verificationDocumentSid
            self.`extension` = `extension`
            self.callDelay = callDelay
        }
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.ListQuery.Status?
        @Named("PhoneNumber")
        public var phoneNumber: String?
        @Named("IncomingPhoneNumberSid")
        public var incomingPhoneNumberSid: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            status: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.ListQuery.Status? = nil,
            phoneNumber: String? = nil,
            incomingPhoneNumberSid: String? = nil,
            friendlyName: String? = nil,
            uniqueName: String? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.status = status
            self.phoneNumber = phoneNumber
            self.incomingPhoneNumberSid = incomingPhoneNumberSid
            self.friendlyName = friendlyName
            self.uniqueName = uniqueName
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("PhoneNumber")
        public var phoneNumber: String
        @Named("SmsCapability")
        public var smsCapability: Bool
        @Named("AccountSid")
        public var accountSid: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("CcEmails")
        public var ccEmails: [String]?
        @Named("SmsUrl")
        public var smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsMethod")
        public var smsMethod: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create.SmsMethod?
        @Named("SmsFallbackUrl")
        public var smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsFallbackMethod")
        public var smsFallbackMethod: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create.SmsFallbackMethod?
        @Named("StatusCallbackUrl")
        public var statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create.StatusCallbackMethod?
        @Named("SmsApplicationSid")
        public var smsApplicationSid: String?
        @Named("AddressSid")
        public var addressSid: String?
        @Named("Email")
        public var email: String?
        @Named("VerificationType")
        public var verificationType: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create.VerificationType?
        @Named("VerificationDocumentSid")
        public var verificationDocumentSid: String?

        public init(
            phoneNumber: String,
            smsCapability: Bool,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            uniqueName: String? = nil,
            ccEmails: [String]? = nil,
            smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsMethod: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create.SmsMethod? = nil,
            smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsFallbackMethod: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create.SmsFallbackMethod? = nil,
            statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create.StatusCallbackMethod? = nil,
            smsApplicationSid: String? = nil,
            addressSid: String? = nil,
            email: String? = nil,
            verificationType: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create.VerificationType? = nil,
            verificationDocumentSid: String? = nil
        ) {
            self.phoneNumber = phoneNumber
            self.smsCapability = smsCapability
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.uniqueName = uniqueName
            self.ccEmails = ccEmails
            self.smsUrl = smsUrl
            self.smsMethod = smsMethod
            self.smsFallbackUrl = smsFallbackUrl
            self.smsFallbackMethod = smsFallbackMethod
            self.statusCallbackUrl = statusCallbackUrl
            self.statusCallbackMethod = statusCallbackMethod
            self.smsApplicationSid = smsApplicationSid
            self.addressSid = addressSid
            self.email = email
            self.verificationType = verificationType
            self.verificationDocumentSid = verificationDocumentSid
        }
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders {
    public enum Reply {}
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var items: [Twilio.Preview.HostedNumbersHostedNumberOrder]?
        public var meta: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Reply.List.Meta?

        public init(items: [Twilio.Preview.HostedNumbersHostedNumberOrder]? = nil, meta: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Reply.List.Meta? = nil) {
            self.items = items
            self.meta = meta
        }
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Update.VerificationType {
    public var description: String { rawValue }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case twilioProcessing = "twilio-processing"
        case received
        case pendingVerification = "pending-verification"
        case verified
        case pendingLoa = "pending-loa"
        case carrierProcessing = "carrier-processing"
        case testing
        case completed
        case failed
        case actionRequired = "action-required"
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Update {
    public enum VerificationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case phoneCall = "phone-call"
        case phoneBill = "phone-bill"
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case twilioProcessing = "twilio-processing"
        case received
        case pendingVerification = "pending-verification"
        case verified
        case pendingLoa = "pending-loa"
        case carrierProcessing = "carrier-processing"
        case testing
        case completed
        case failed
        case actionRequired = "action-required"
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Reply.List {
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

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create.SmsMethod {
    public var description: String { rawValue }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create.SmsFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create.VerificationType {
    public var description: String { rawValue }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create {
    public enum SmsMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create {
    public enum SmsFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Create {
    public enum VerificationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case phoneCall = "phone-call"
        case phoneBill = "phone-bill"
    }
}
