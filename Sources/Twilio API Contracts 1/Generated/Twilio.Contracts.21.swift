public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3986
public import Twilio
public import Twilio_API_Types

extension TwilioContracts1.Accounts.Calls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserDefinedMessageSubscriptions: UserDefinedMessageSubscriptions.Interface, Sendable {
        public protocol Interface {
            func delete(accountSid: String, callSid: String, sid: String) async throws(Twilio.Failure)
            func create(
                accountSid: String,
                callSid: String,
                _ request: TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions.Request.Create
            ) async throws(Twilio.Failure) -> Twilio.CallUserDefinedMessageSubscription
        }
    }
}

extension TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions: HTTP.Interface {}

extension TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        \.callSid
        "UserDefinedMessageSubscriptions.json"
        HTTP.Body.form(TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions.Request.Create.self)
    }
}

extension TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        \.callSid
        "UserDefinedMessageSubscriptions"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions {
    public enum Request {}
}

extension TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Callback")
        public var callback: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("IdempotencyKey")
        public var idempotencyKey: String?
        @Named("Method")
        public var method: TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions.Request.Create.Method?

        public init(
            callback: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            idempotencyKey: String? = nil,
            method: TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions.Request.Create.Method? = nil
        ) {
            self.callback = callback
            self.idempotencyKey = idempotencyKey
            self.method = method
        }
    }
}

extension TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions.Request.Create.Method {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions.Request.Create {
    public enum Method: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
