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
    public struct Promote: Promote.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioAccountsContracts.API.V1.AuthTokens.Promote.Request.Create) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.AuthTokenPromotion
        }
    }
}

extension TwilioAccountsContracts.API.V1.AuthTokens.Promote: HTTP.Interface {}

extension TwilioAccountsContracts.API.V1.AuthTokens.Promote.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/AuthTokens/Promote"
        HTTP.Body.form(TwilioAccountsContracts.API.V1.AuthTokens.Promote.Request.Create.self)
    }
}

extension TwilioAccountsContracts.API.V1.AuthTokens.Promote {
    public enum Request {}
}

extension TwilioAccountsContracts.API.V1.AuthTokens.Promote.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("SuppressEmailNotification")
        public var suppressEmailNotification: Bool?

        public init(suppressEmailNotification: Bool? = nil) {
            self.suppressEmailNotification = suppressEmailNotification
        }
    }
}
