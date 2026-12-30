public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Accounts_Types

extension TwilioAccountsContracts.API.V1.Messaging.GeoPermissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Inheritance: Inheritance.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.MessagingGeopermissionsInheritance
            func update(
                _ request: TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Inheritance.Request.Update
            ) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.MessagingGeopermissionsInheritance
        }
    }
}

extension TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Inheritance: HTTP.Interface {}

extension TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Inheritance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Messaging/GeoPermissions/Inheritance"
    }
}

extension TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Inheritance.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/Messaging/GeoPermissions/Inheritance"
        HTTP.Body.json(TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Inheritance.Request.Update.self)
    }
}

extension TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Inheritance {
    public enum Request {}
}

extension TwilioAccountsContracts.API.V1.Messaging.GeoPermissions.Inheritance.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var inheritance: Bool

        public init(inheritance: Bool) {
            self.inheritance = inheritance
        }
    }
}
