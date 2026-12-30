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
public import Twilio_API_Sync_Types

extension TwilioSyncContracts.API.V1.Services.Documents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func get(serviceSid: String, documentSid: String, identity: String) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceDocumentPermission
            func update(
                serviceSid: String,
                documentSid: String,
                identity: String,
                _ request: TwilioSyncContracts.API.V1.Services.Documents.Permissions.Request.Update
            ) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceDocumentPermission
            func delete(serviceSid: String, documentSid: String, identity: String) async throws(Twilio.Sync.Failure)
            func list(
                serviceSid: String,
                documentSid: String,
                _ query: TwilioSyncContracts.API.V1.Services.Documents.Permissions.Request.ListQuery
            ) async throws(Twilio.Sync.Failure) -> TwilioSyncContracts.API.V1.Services.Documents.Permissions.Reply.List
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Permissions: HTTP.Interface {}

extension TwilioSyncContracts.API.V1.Services.Documents.Permissions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Documents"
        \.documentSid
        "Permissions"
        \.identity
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Permissions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Documents"
        \.documentSid
        "Permissions"
        \.identity
        HTTP.Body.form(TwilioSyncContracts.API.V1.Services.Documents.Permissions.Request.Update.self)
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Permissions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "Documents"
        \.documentSid
        "Permissions"
        \.identity
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Permissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Documents"
        \.documentSid
        "Permissions"
        HTTP.Query.form(TwilioSyncContracts.API.V1.Services.Documents.Permissions.Request.ListQuery.self)
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Permissions {
    public enum Request {}
}

extension TwilioSyncContracts.API.V1.Services.Documents.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Read")
        public var read: Bool
        @Named("Write")
        public var write: Bool
        @Named("Manage")
        public var manage: Bool

        public init(read: Bool, write: Bool, manage: Bool) {
            self.read = read
            self.write = write
            self.manage = manage
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Permissions.Request {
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

extension TwilioSyncContracts.API.V1.Services.Documents.Permissions {
    public enum Reply {}
}

extension TwilioSyncContracts.API.V1.Services.Documents.Permissions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var permissions: [Twilio.Sync.ServiceDocumentPermission]?
        public var meta: TwilioSyncContracts.API.V1.Services.Documents.Permissions.Reply.List.Meta?

        public init(permissions: [Twilio.Sync.ServiceDocumentPermission]? = nil, meta: TwilioSyncContracts.API.V1.Services.Documents.Permissions.Reply.List.Meta? = nil) {
            self.permissions = permissions
            self.meta = meta
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Permissions.Reply.List {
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
