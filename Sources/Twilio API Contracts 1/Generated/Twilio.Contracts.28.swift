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

extension TwilioContracts1.Accounts.IncomingPhoneNumbers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AssignedAddOns: AssignedAddOns.Interface, Sendable {
        public protocol Interface {
            var extensions: TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Extensions { get }
            func get(accountSid: String, resourceSid: String, assignedAddOnSid: String) async throws(Twilio.Failure) -> Twilio.IncomingPhoneNumberAssignedAddOn
            func delete(accountSid: String, resourceSid: String, assignedAddOnSid: String) async throws(Twilio.Failure)
            func list(
                accountSid: String,
                resourceSid: String,
                _ query: TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Request.ListQuery
            ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Reply.List
            func create(
                accountSid: String,
                resourceSid: String,
                _ request: TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Request.Create
            ) async throws(Twilio.Failure) -> Twilio.IncomingPhoneNumberAssignedAddOn
        }
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns: HTTP.Interface {}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "IncomingPhoneNumbers"
        \.resourceSid
        "AssignedAddOns.json"
        HTTP.Query.form(TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Request.ListQuery.self)
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "IncomingPhoneNumbers"
        \.resourceSid
        "AssignedAddOns.json"
        HTTP.Body.form(TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Request.Create.self)
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "IncomingPhoneNumbers"
        \.resourceSid
        "AssignedAddOns"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "IncomingPhoneNumbers"
        \.resourceSid
        "AssignedAddOns"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns {
    public enum Request {}
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("InstalledAddOnSid")
        public var installedAddOnSid: String

        public init(installedAddOnSid: String) {
            self.installedAddOnSid = installedAddOnSid
        }
    }
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns {
    public enum Reply {}
}

extension TwilioContracts1.Accounts.IncomingPhoneNumbers.AssignedAddOns.Reply {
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
        public var assignedAddOns: [Twilio.IncomingPhoneNumberAssignedAddOn]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            assignedAddOns: [Twilio.IncomingPhoneNumberAssignedAddOn]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.assignedAddOns = assignedAddOns
        }
    }
}
