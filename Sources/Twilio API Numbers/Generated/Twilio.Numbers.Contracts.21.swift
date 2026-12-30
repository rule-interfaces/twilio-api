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

extension TwilioNumbersContracts.API.V2.HostedNumber {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthorizationDocuments: AuthorizationDocuments.Interface, Sendable {
        public protocol Interface {
            var dependentHostedNumberOrders: TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders { get }
            func list(
                _ query: TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Request.ListQuery
            ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Reply.List
            func create(_ request: TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Request.Create) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2AuthorizationDocument
            func get(signingDocumentSid: String) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2AuthorizationDocument
            func delete(signingDocumentSid: String) async throws(Twilio.Numbers.Failure)
        }
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments: HTTP.Interface {}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/HostedNumber/AuthorizationDocuments"
        HTTP.Query.form(TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Request.ListQuery.self)
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/HostedNumber/AuthorizationDocuments"
        HTTP.Body.form(TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Request.Create.self)
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/HostedNumber/AuthorizationDocuments"
        \.signingDocumentSid
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/HostedNumber/AuthorizationDocuments"
        \.signingDocumentSid
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments {
    public enum Request {}
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Email")
        public var email: String?
        @Named("Status")
        public var status: TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Request.ListQuery.Status?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            email: String? = nil,
            status: TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Request.ListQuery.Status? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.email = email
            self.status = status
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("AddressSid")
        public var addressSid: String
        @Named("Email")
        public var email: String
        @Named("ContactPhoneNumber")
        public var contactPhoneNumber: String
        @Named("HostedNumberOrderSids")
        public var hostedNumberOrderSids: [String]
        @Named("ContactTitle")
        public var contactTitle: String?
        @Named("CcEmails")
        public var ccEmails: [String]?

        public init(addressSid: String, email: String, contactPhoneNumber: String, hostedNumberOrderSids: [String], contactTitle: String? = nil, ccEmails: [String]? = nil) {
            self.addressSid = addressSid
            self.email = email
            self.contactPhoneNumber = contactPhoneNumber
            self.hostedNumberOrderSids = hostedNumberOrderSids
            self.contactTitle = contactTitle
            self.ccEmails = ccEmails
        }
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments {
    public enum Reply {}
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var items: [Twilio.Numbers.V2AuthorizationDocument]?
        public var meta: TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Reply.List.Meta?

        public init(items: [Twilio.Numbers.V2AuthorizationDocument]? = nil, meta: TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Reply.List.Meta? = nil) {
            self.items = items
            self.meta = meta
        }
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case opened
        case signing
        case signed
        case canceled
        case failed
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Reply.List {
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
