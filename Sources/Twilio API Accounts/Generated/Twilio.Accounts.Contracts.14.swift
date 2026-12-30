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

extension TwilioAccountsContracts.API.V1.Messaging {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GeoPermissions: GeoPermissions.Interface, Sendable {
        public protocol Interface {
            var inheritance: TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Inheritance { get }
            func get(_ query: TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Request.GetQuery) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.MessagingGeopermissions
            func update(_ request: TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Request.Update) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.MessagingGeopermissions
        }
    }
}

extension TwilioAccountsContracts.API.V1.Messaging.GeoPermissions: HTTP.Interface {}

extension TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Messaging/GeoPermissions"
        HTTP.Query.form(TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Request.GetQuery.self)
    }
}

extension TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/Messaging/GeoPermissions"
        HTTP.Body.form(TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Request.Update.self)
    }
}

extension TwilioAccountsContracts.API.V1.Messaging.GeoPermissions {
    public enum Request {}
}

extension TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("CountryCode")
        public var countryCode: String?

        public init(countryCode: String? = nil) {
            self.countryCode = countryCode
        }
    }
}

extension TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Permissions")
        public var permissions: [[String: String]]

        public init(permissions: [[String: String]]) {
            self.permissions = permissions
        }
    }
}
