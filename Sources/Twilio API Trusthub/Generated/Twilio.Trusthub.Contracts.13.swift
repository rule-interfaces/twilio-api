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

extension TwilioTrusthubContracts.API.V1.CustomerProfiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EntityAssignments: EntityAssignments.Interface, Sendable {
        public protocol Interface {
            func list(
                customerProfileSid: String,
                _ query: TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Request.ListQuery
            ) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Reply.List
            func create(
                customerProfileSid: String,
                _ request: TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Request.Create
            ) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfileEntityAssignment
            func get(customerProfileSid: String, sid: String) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfileEntityAssignment
            func delete(customerProfileSid: String, sid: String) async throws(Twilio.Trusthub.Failure)
        }
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments: HTTP.Interface {}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/CustomerProfiles"
        \.customerProfileSid
        "EntityAssignments"
        HTTP.Query.form(TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Request.ListQuery.self)
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/CustomerProfiles"
        \.customerProfileSid
        "EntityAssignments"
        HTTP.Body.form(TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Request.Create.self)
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/CustomerProfiles"
        \.customerProfileSid
        "EntityAssignments"
        \.sid
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/CustomerProfiles"
        \.customerProfileSid
        "EntityAssignments"
        \.sid
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments {
    public enum Request {}
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("ObjectType")
        public var objectType: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(objectType: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.objectType = objectType
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("ObjectSid")
        public var objectSid: String

        public init(objectSid: String) {
            self.objectSid = objectSid
        }
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments {
    public enum Reply {}
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var results: [Twilio.Trusthub.CustomerProfileEntityAssignment]?
        public var meta: TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Reply.List.Meta?

        public init(results: [Twilio.Trusthub.CustomerProfileEntityAssignment]? = nil, meta: TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Reply.List.Meta? = nil) {
            self.results = results
            self.meta = meta
        }
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Reply.List {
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
