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
public import Twilio_API_Trusthub_Types

extension TwilioTrusthubContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomerProfiles: CustomerProfiles.Interface, Sendable {
        public protocol Interface {
            var channelEndpointAssignments: TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments { get }
            var entityAssignments: TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments { get }
            var evaluations: TwilioTrusthubContracts.API.V1.CustomerProfiles.Evaluations { get }
            var provisionalCopy: TwilioTrusthubContracts.API.V1.CustomerProfiles.ProvisionalCopy { get }
            func list(_ query: TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.ListQuery) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.CustomerProfiles.Reply.List
            func create(_ request: TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.Create) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfile
            func get(customerProfileSid: String) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfile
            func update(customerProfileSid: String, _ request: TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.Update) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfile
            func delete(customerProfileSid: String) async throws(Twilio.Trusthub.Failure)
        }
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles: HTTP.Interface {}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/CustomerProfiles"
        HTTP.Query.form(TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.ListQuery.self)
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/CustomerProfiles"
        HTTP.Body.form(TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.Create.self)
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/CustomerProfiles"
        \.customerProfileSid
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/CustomerProfiles"
        \.customerProfileSid
        HTTP.Body.form(TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.Update.self)
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/CustomerProfiles"
        \.customerProfileSid
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles {
    public enum Request {}
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.ListQuery.Status?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("PolicySid")
        public var policySid: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            status: TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.ListQuery.Status? = nil,
            friendlyName: String? = nil,
            policySid: String? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.status = status
            self.friendlyName = friendlyName
            self.policySid = policySid
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("Email")
        public var email: String
        @Named("PolicySid")
        public var policySid: String
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(friendlyName: String, email: String, policySid: String, statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.friendlyName = friendlyName
            self.email = email
            self.policySid = policySid
            self.statusCallback = statusCallback
        }
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.Update.Status?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Email")
        public var email: String?

        public init(
            status: TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.Update.Status? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            friendlyName: String? = nil,
            email: String? = nil
        ) {
            self.status = status
            self.statusCallback = statusCallback
            self.friendlyName = friendlyName
            self.email = email
        }
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles {
    public enum Reply {}
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var results: [Twilio.Trusthub.CustomerProfile]?
        public var meta: TwilioTrusthubContracts.API.V1.CustomerProfiles.Reply.List.Meta?

        public init(results: [Twilio.Trusthub.CustomerProfile]? = nil, meta: TwilioTrusthubContracts.API.V1.CustomerProfiles.Reply.List.Meta? = nil) {
            self.results = results
            self.meta = meta
        }
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft
        case pendingReview = "pending-review"
        case inReview = "in-review"
        case twilioRejected = "twilio-rejected"
        case twilioApproved = "twilio-approved"
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.Reply.List {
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

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft
        case pendingReview = "pending-review"
        case inReview = "in-review"
        case twilioRejected = "twilio-rejected"
        case twilioApproved = "twilio-approved"
    }
}
