import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Organizations_Types

extension TwilioOrganizationsContracts.API.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func list(
                organizationSid: String,
                _ query: TwilioOrganizationsContracts.API.Organizations.Accounts.Request.ListQuery
            ) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.PublicApiAccountResponsePage
            func get(organizationSid: String, accountSid: String) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.PublicApiAccountResponse
        }
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Accounts: HTTP.Interface {}

extension TwilioOrganizationsContracts.API.Organizations.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "Organizations"
        \.organizationSid
        "Accounts"
        HTTP.Query.form(TwilioOrganizationsContracts.API.Organizations.Accounts.Request.ListQuery.self)
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "Organizations"
        \.organizationSid
        "Accounts"
        \.accountSid
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Accounts {
    public enum Request {}
}

extension TwilioOrganizationsContracts.API.Organizations.Accounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int32?
        @Named("PageToken")
        public var pageToken: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}
