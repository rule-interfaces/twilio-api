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
    public struct SmsPumpingProtection: SmsPumpingProtection.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.MessagingSmsPumpingProtection
            func update(_ request: TwilioAccountsContracts.API.V1.Messaging.SmsPumpingProtection.Request.Update) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.MessagingSmsPumpingProtection
        }
    }
}

extension TwilioAccountsContracts.API.V1.Messaging.SmsPumpingProtection: HTTP.Interface {}

extension TwilioAccountsContracts.API.V1.Messaging.SmsPumpingProtection.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Messaging/SmsPumpingProtection"
    }
}

extension TwilioAccountsContracts.API.V1.Messaging.SmsPumpingProtection.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Messaging/SmsPumpingProtection"
        HTTP.Body.form(TwilioAccountsContracts.API.V1.Messaging.SmsPumpingProtection.Request.Update.self)
    }
}

extension TwilioAccountsContracts.API.V1.Messaging.SmsPumpingProtection {
    public enum Request {}
}

extension TwilioAccountsContracts.API.V1.Messaging.SmsPumpingProtection.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("ProtectionMode")
        public var protectionMode: String
        @Named("DefaultProtectionLevel")
        public var defaultProtectionLevel: String?
        @Named("MessageIntent")
        public var messageIntent: String?
        @Named("CountrySpecificProtectionLevel")
        public var countrySpecificProtectionLevel: [String: String]?

        public init(protectionMode: String, defaultProtectionLevel: String? = nil, messageIntent: String? = nil, countrySpecificProtectionLevel: [String: String]? = nil) {
            self.protectionMode = protectionMode
            self.defaultProtectionLevel = defaultProtectionLevel
            self.messageIntent = messageIntent
            self.countrySpecificProtectionLevel = countrySpecificProtectionLevel
        }
    }
}
