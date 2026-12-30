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

extension TwilioAccountsContracts.API.V1.SafeList {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Numbers: Numbers.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TwilioAccountsContracts.API.V1.SafeList.Numbers.Request.GetQuery) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.Safelist
            func create(_ request: TwilioAccountsContracts.API.V1.SafeList.Numbers.Request.Create) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.Safelist
            func delete(_ query: TwilioAccountsContracts.API.V1.SafeList.Numbers.Request.DeleteQuery) async throws(Twilio.Accounts.Failure)
        }
    }
}

extension TwilioAccountsContracts.API.V1.SafeList.Numbers: HTTP.Interface {}

extension TwilioAccountsContracts.API.V1.SafeList.Numbers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/SafeList/Numbers"
        HTTP.Query.form(TwilioAccountsContracts.API.V1.SafeList.Numbers.Request.GetQuery.self)
    }
}

extension TwilioAccountsContracts.API.V1.SafeList.Numbers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/SafeList/Numbers"
        HTTP.Body.form(TwilioAccountsContracts.API.V1.SafeList.Numbers.Request.Create.self)
    }
}

extension TwilioAccountsContracts.API.V1.SafeList.Numbers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/SafeList/Numbers"
        HTTP.Query.form(TwilioAccountsContracts.API.V1.SafeList.Numbers.Request.DeleteQuery.self)
    }
}

extension TwilioAccountsContracts.API.V1.SafeList.Numbers {
    public enum Request {}
}

extension TwilioAccountsContracts.API.V1.SafeList.Numbers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("PhoneNumber")
        public var phoneNumber: String?

        public init(phoneNumber: String? = nil) {
            self.phoneNumber = phoneNumber
        }
    }
}

extension TwilioAccountsContracts.API.V1.SafeList.Numbers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("PhoneNumber")
        public var phoneNumber: String

        public init(phoneNumber: String) {
            self.phoneNumber = phoneNumber
        }
    }
}

extension TwilioAccountsContracts.API.V1.SafeList.Numbers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("PhoneNumber")
        public var phoneNumber: String?

        public init(phoneNumber: String? = nil) {
            self.phoneNumber = phoneNumber
        }
    }
}
