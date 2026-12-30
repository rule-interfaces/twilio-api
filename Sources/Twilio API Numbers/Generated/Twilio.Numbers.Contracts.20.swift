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
public import Twilio_API_Numbers_Types

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DependentHostedNumberOrders: DependentHostedNumberOrders.Interface, Sendable {
        public protocol Interface {
            func list(
                signingDocumentSid: String,
                _ query: TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.Request.ListQuery
            ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.Reply.List
        }
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders: HTTP.Interface {}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/HostedNumber/AuthorizationDocuments"
        \.signingDocumentSid
        "DependentHostedNumberOrders"
        HTTP.Query.form(TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.Request.ListQuery.self)
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders {
    public enum Request {}
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.Request.ListQuery.Status?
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
            status: TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.Request.ListQuery.Status? = nil,
            phoneNumber: String? = nil,
            incomingPhoneNumberSid: String? = nil,
            friendlyName: String? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.status = status
            self.phoneNumber = phoneNumber
            self.incomingPhoneNumberSid = incomingPhoneNumberSid
            self.friendlyName = friendlyName
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders {
    public enum Reply {}
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var items: [Twilio.Numbers.V2AuthorizationDocumentDependentHostedNumberOrder]?
        public var meta: TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.Reply.List.Meta?

        public init(
            items: [Twilio.Numbers.V2AuthorizationDocumentDependentHostedNumberOrder]? = nil,
            meta: TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.Reply.List.Meta? = nil
        ) {
            self.items = items
            self.meta = meta
        }
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case received
        case verified
        case pendingLoa = "pending-loa"
        case carrierProcessing = "carrier-processing"
        case completed
        case failed
        case actionRequired = "action-required"
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.Reply.List {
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
