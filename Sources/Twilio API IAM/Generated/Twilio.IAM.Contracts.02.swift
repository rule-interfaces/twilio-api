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
public import Twilio_API_IAM_Types

extension TwilioIAMContracts.API.V1.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func list(
                roleSid: String,
                _ query: TwilioIAMContracts.API.V1.Roles.Permissions.Request.ListQuery
            ) async throws(Twilio.IAM.Failure) -> TwilioIAMContracts.API.V1.Roles.Permissions.Reply.List
        }
    }
}

extension TwilioIAMContracts.API.V1.Roles.Permissions: HTTP.Interface {}

extension TwilioIAMContracts.API.V1.Roles.Permissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Roles"
        \.roleSid
        "Permissions"
        HTTP.Query.form(TwilioIAMContracts.API.V1.Roles.Permissions.Request.ListQuery.self)
    }
}

extension TwilioIAMContracts.API.V1.Roles.Permissions {
    public enum Request {}
}

extension TwilioIAMContracts.API.V1.Roles.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int32?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(pageSize: Int32? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioIAMContracts.API.V1.Roles.Permissions {
    public enum Reply {}
}

extension TwilioIAMContracts.API.V1.Roles.Permissions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var permissions: [Twilio.IAM.RolePermission]?
        public var meta: TwilioIAMContracts.API.V1.Roles.Permissions.Reply.List.Meta?

        public init(permissions: [Twilio.IAM.RolePermission]? = nil, meta: TwilioIAMContracts.API.V1.Roles.Permissions.Reply.List.Meta? = nil) {
            self.permissions = permissions
            self.meta = meta
        }
    }
}

extension TwilioIAMContracts.API.V1.Roles.Permissions.Reply.List {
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
