import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Twilio_API_Flex_Types

extension TwilioFlexContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TwilioFlexContracts.API.V1.Configuration.Request.GetQuery) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Configuration
            func update(_ request: JSON) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Configuration
        }
    }
}

extension TwilioFlexContracts.API.V1.Configuration: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Configuration"
        HTTP.Query.form(TwilioFlexContracts.API.V1.Configuration.Request.GetQuery.self)
    }
}

extension TwilioFlexContracts.API.V1.Configuration.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Configuration"
        HTTP.Body.json(JSON.self)
    }
}

extension TwilioFlexContracts.API.V1.Configuration {
    public enum Request {}
}

extension TwilioFlexContracts.API.V1.Configuration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("UiVersion")
        public var uiVersion: String?

        public init(uiVersion: String? = nil) {
            self.uiVersion = uiVersion
        }
    }
}
