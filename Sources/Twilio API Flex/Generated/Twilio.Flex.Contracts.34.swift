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
public import Twilio_API_Flex_Types

extension TwilioFlexContracts.API.V2.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func get(instanceSid: String, flexUserSid: String) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V2FlexUser
            func update(instanceSid: String, flexUserSid: String, _ request: TwilioFlexContracts.API.V2.Instances.Users.Request.Update) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V2FlexUser
        }
    }
}

extension TwilioFlexContracts.API.V2.Instances.Users: HTTP.Interface {}

extension TwilioFlexContracts.API.V2.Instances.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Instances"
        \.instanceSid
        "Users"
        \.flexUserSid
    }
}

extension TwilioFlexContracts.API.V2.Instances.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Instances"
        \.instanceSid
        "Users"
        \.flexUserSid
        HTTP.Body.form(TwilioFlexContracts.API.V2.Instances.Users.Request.Update.self)
    }
}

extension TwilioFlexContracts.API.V2.Instances.Users {
    public enum Request {}
}

extension TwilioFlexContracts.API.V2.Instances.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Email")
        public var email: String?
        @Named("UserSid")
        public var userSid: String?
        @Named("Locale")
        public var locale: String?

        public init(email: String? = nil, userSid: String? = nil, locale: String? = nil) {
            self.email = email
            self.userSid = userSid
            self.locale = locale
        }
    }
}
