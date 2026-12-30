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
public import Twilio_API_Accounts_Types

extension TwilioAccountsContracts.API.V1.AuthTokens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secondary: Secondary.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioAccountsContracts.API.V1.AuthTokens.Secondary.Request.Create) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.SecondaryAuthToken
            func delete(_ query: TwilioAccountsContracts.API.V1.AuthTokens.Secondary.Request.DeleteQuery) async throws(Twilio.Accounts.Failure)
        }
    }
}

extension TwilioAccountsContracts.API.V1.AuthTokens.Secondary: HTTP.Interface {}

extension TwilioAccountsContracts.API.V1.AuthTokens.Secondary.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/AuthTokens/Secondary"
        HTTP.Body.form(TwilioAccountsContracts.API.V1.AuthTokens.Secondary.Request.Create.self)
    }
}

extension TwilioAccountsContracts.API.V1.AuthTokens.Secondary.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/AuthTokens/Secondary"
        HTTP.Query.form(TwilioAccountsContracts.API.V1.AuthTokens.Secondary.Request.DeleteQuery.self)
    }
}

extension TwilioAccountsContracts.API.V1.AuthTokens.Secondary {
    public enum Request {}
}

extension TwilioAccountsContracts.API.V1.AuthTokens.Secondary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("SuppressEmailNotification")
        public var suppressEmailNotification: Bool?

        public init(suppressEmailNotification: Bool? = nil) {
            self.suppressEmailNotification = suppressEmailNotification
        }
    }
}

extension TwilioAccountsContracts.API.V1.AuthTokens.Secondary.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("SuppressEmailNotification")
        public var suppressEmailNotification: Bool?

        public init(suppressEmailNotification: Bool? = nil) {
            self.suppressEmailNotification = suppressEmailNotification
        }
    }
}
