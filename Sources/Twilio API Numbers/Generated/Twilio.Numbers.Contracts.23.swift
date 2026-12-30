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
public import Twilio_API_Numbers_Types

extension TwilioNumbersContracts.API.V2.HostedNumber {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            var bulk: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Bulk { get }
            func get(sid: String) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2HostedNumberOrder
            func update(sid: String, _ request: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Update) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2HostedNumberOrder
            func delete(sid: String) async throws(Twilio.Numbers.Failure)
            func list(_ query: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.ListQuery) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V2.HostedNumber.Orders.Reply.List
            func create(_ request: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2HostedNumberOrder
        }
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders: HTTP.Interface {}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/HostedNumber/Orders"
        \.sid
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v2/HostedNumber/Orders/Bulk")
        "v2/HostedNumber/Orders"
        \.sid
        HTTP.Body.form(TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Update.self)
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/HostedNumber/Orders"
        \.sid
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/HostedNumber/Orders"
        HTTP.Query.form(TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.ListQuery.self)
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/HostedNumber/Orders"
        HTTP.Body.form(TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create.self)
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders {
    public enum Request {}
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Update.Status
        @Named("VerificationCallDelay")
        public var verificationCallDelay: Int64?
        @Named("VerificationCallExtension")
        public var verificationCallExtension: String?

        public init(status: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Update.Status, verificationCallDelay: Int64? = nil, verificationCallExtension: String? = nil) {
            self.status = status
            self.verificationCallDelay = verificationCallDelay
            self.verificationCallExtension = verificationCallExtension
        }
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.ListQuery.Status?
        @Named("SmsCapability")
        public var smsCapability: Bool?
        @Named("PhoneNumber")
        public var phoneNumber: String?
        @Named("IncomingPhoneNumberSid")
        public var incomingPhoneNumberSid: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            status: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.ListQuery.Status? = nil,
            smsCapability: Bool? = nil,
            phoneNumber: String? = nil,
            incomingPhoneNumberSid: String? = nil,
            friendlyName: String? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.status = status
            self.smsCapability = smsCapability
            self.phoneNumber = phoneNumber
            self.incomingPhoneNumberSid = incomingPhoneNumberSid
            self.friendlyName = friendlyName
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("PhoneNumber")
        public var phoneNumber: String
        @Named("ContactPhoneNumber")
        public var contactPhoneNumber: String
        @Named("AddressSid")
        public var addressSid: String
        @Named("Email")
        public var email: String
        @Named("AccountSid")
        public var accountSid: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("CcEmails")
        public var ccEmails: [String]?
        @Named("SmsUrl")
        public var smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsMethod")
        public var smsMethod: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create.SmsMethod?
        @Named("SmsFallbackUrl")
        public var smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsCapability")
        public var smsCapability: Bool?
        @Named("SmsFallbackMethod")
        public var smsFallbackMethod: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create.SmsFallbackMethod?
        @Named("StatusCallbackUrl")
        public var statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create.StatusCallbackMethod?
        @Named("SmsApplicationSid")
        public var smsApplicationSid: String?
        @Named("ContactTitle")
        public var contactTitle: String?

        public init(
            phoneNumber: String,
            contactPhoneNumber: String,
            addressSid: String,
            email: String,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            ccEmails: [String]? = nil,
            smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsMethod: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create.SmsMethod? = nil,
            smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsCapability: Bool? = nil,
            smsFallbackMethod: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create.SmsFallbackMethod? = nil,
            statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create.StatusCallbackMethod? = nil,
            smsApplicationSid: String? = nil,
            contactTitle: String? = nil
        ) {
            self.phoneNumber = phoneNumber
            self.contactPhoneNumber = contactPhoneNumber
            self.addressSid = addressSid
            self.email = email
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.ccEmails = ccEmails
            self.smsUrl = smsUrl
            self.smsMethod = smsMethod
            self.smsFallbackUrl = smsFallbackUrl
            self.smsCapability = smsCapability
            self.smsFallbackMethod = smsFallbackMethod
            self.statusCallbackUrl = statusCallbackUrl
            self.statusCallbackMethod = statusCallbackMethod
            self.smsApplicationSid = smsApplicationSid
            self.contactTitle = contactTitle
        }
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders {
    public enum Reply {}
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var items: [Twilio.Numbers.V2HostedNumberOrder]?
        public var meta: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Reply.List.Meta?

        public init(items: [Twilio.Numbers.V2HostedNumberOrder]? = nil, meta: TwilioNumbersContracts.API.V2.HostedNumber.Orders.Reply.List.Meta? = nil) {
            self.items = items
            self.meta = meta
        }
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Update {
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

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.ListQuery {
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

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Reply.List {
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

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create.SmsMethod {
    public var description: String { rawValue }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create.SmsFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create {
    public enum SmsMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create {
    public enum SmsFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.Orders.Request.Create {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
