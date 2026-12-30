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
    public struct AuthorizationDocuments: AuthorizationDocuments.Interface, Sendable {
        public protocol Interface {
            var dependentHostedNumberOrders: TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.DependentHostedNumberOrders { get }
            func list(
                _ query: TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.ListQuery
            ) async throws(Twilio.Preview.Failure) -> TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Reply.List
            func create(
                _ request: TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.Create
            ) async throws(Twilio.Preview.Failure) -> Twilio.Preview.HostedNumbersAuthorizationDocument
            func get(signingDocumentSid: String) async throws(Twilio.Preview.Failure) -> Twilio.Preview.HostedNumbersAuthorizationDocument
            func update(
                signingDocumentSid: String,
                _ request: TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.Update
            ) async throws(Twilio.Preview.Failure) -> Twilio.Preview.HostedNumbersAuthorizationDocument
            func delete(signingDocumentSid: String) async throws(Twilio.Preview.Failure)
        }
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments: HTTP.Interface {}

extension TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "HostedNumbers/AuthorizationDocuments"
        HTTP.Query.form(TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.ListQuery.self)
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "HostedNumbers/AuthorizationDocuments"
        HTTP.Body.form(TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.Create.self)
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "HostedNumbers/AuthorizationDocuments"
        \.signingDocumentSid
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "HostedNumbers/AuthorizationDocuments"
        \.signingDocumentSid
        HTTP.Body.form(TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.Update.self)
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "HostedNumbers/AuthorizationDocuments"
        \.signingDocumentSid
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments {
    public enum Request {}
}

extension TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Email")
        public var email: String?
        @Named("Status")
        public var status: TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.ListQuery.Status?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            email: String? = nil,
            status: TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.ListQuery.Status? = nil,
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

extension TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("HostedNumberOrderSids")
        public var hostedNumberOrderSids: [String]
        @Named("AddressSid")
        public var addressSid: String
        @Named("Email")
        public var email: String
        @Named("ContactTitle")
        public var contactTitle: String
        @Named("ContactPhoneNumber")
        public var contactPhoneNumber: String
        @Named("CcEmails")
        public var ccEmails: [String]?

        public init(hostedNumberOrderSids: [String], addressSid: String, email: String, contactTitle: String, contactPhoneNumber: String, ccEmails: [String]? = nil) {
            self.hostedNumberOrderSids = hostedNumberOrderSids
            self.addressSid = addressSid
            self.email = email
            self.contactTitle = contactTitle
            self.contactPhoneNumber = contactPhoneNumber
            self.ccEmails = ccEmails
        }
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("HostedNumberOrderSids")
        public var hostedNumberOrderSids: [String]?
        @Named("AddressSid")
        public var addressSid: String?
        @Named("Email")
        public var email: String?
        @Named("CcEmails")
        public var ccEmails: [String]?
        @Named("Status")
        public var status: TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.Update.Status?
        @Named("ContactTitle")
        public var contactTitle: String?
        @Named("ContactPhoneNumber")
        public var contactPhoneNumber: String?

        public init(
            hostedNumberOrderSids: [String]? = nil,
            addressSid: String? = nil,
            email: String? = nil,
            ccEmails: [String]? = nil,
            status: TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.Update.Status? = nil,
            contactTitle: String? = nil,
            contactPhoneNumber: String? = nil
        ) {
            self.hostedNumberOrderSids = hostedNumberOrderSids
            self.addressSid = addressSid
            self.email = email
            self.ccEmails = ccEmails
            self.status = status
            self.contactTitle = contactTitle
            self.contactPhoneNumber = contactPhoneNumber
        }
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments {
    public enum Reply {}
}

extension TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var items: [Twilio.Preview.HostedNumbersAuthorizationDocument]?
        public var meta: TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Reply.List.Meta?

        public init(items: [Twilio.Preview.HostedNumbersAuthorizationDocument]? = nil, meta: TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Reply.List.Meta? = nil) {
            self.items = items
            self.meta = meta
        }
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case opened
        case signing
        case signed
        case canceled
        case failed
    }
}

extension TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Reply.List {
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

extension TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case opened
        case signing
        case signed
        case canceled
        case failed
    }
}
