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

extension TwilioAccountsContracts.API.V1.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioAccountsContracts.API.V1.Contacts.Bulk.Request.Create) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.BulkContacts
        }
    }
}

extension TwilioAccountsContracts.API.V1.Contacts.Bulk: HTTP.Interface {}

extension TwilioAccountsContracts.API.V1.Contacts.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Contacts/Bulk"
        HTTP.Body.form(TwilioAccountsContracts.API.V1.Contacts.Bulk.Request.Create.self)
    }
}

extension TwilioAccountsContracts.API.V1.Contacts.Bulk {
    public enum Request {}
}

extension TwilioAccountsContracts.API.V1.Contacts.Bulk.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Items")
        public var items: [[String: String]]

        public init(items: [[String: String]]) {
            self.items = items
        }
    }
}
