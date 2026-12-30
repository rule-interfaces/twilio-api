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
public import Twilio_API_Verify_Types

extension TwilioVerifyContracts.API.V2.SafeList {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Numbers: Numbers.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioVerifyContracts.API.V2.SafeList.Numbers.Request.Create) async throws(Twilio.Verify.Failure) -> Twilio.Verify.Safelist
            func get(phoneNumber: String) async throws(Twilio.Verify.Failure) -> Twilio.Verify.Safelist
            func delete(phoneNumber: String) async throws(Twilio.Verify.Failure)
        }
    }
}

extension TwilioVerifyContracts.API.V2.SafeList.Numbers: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.SafeList.Numbers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/SafeList/Numbers"
        HTTP.Body.form(TwilioVerifyContracts.API.V2.SafeList.Numbers.Request.Create.self)
    }
}

extension TwilioVerifyContracts.API.V2.SafeList.Numbers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/SafeList/Numbers"
        \.phoneNumber
    }
}

extension TwilioVerifyContracts.API.V2.SafeList.Numbers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/SafeList/Numbers"
        \.phoneNumber
    }
}

extension TwilioVerifyContracts.API.V2.SafeList.Numbers {
    public enum Request {}
}

extension TwilioVerifyContracts.API.V2.SafeList.Numbers.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form::Form.Coded {
        @Named("PhoneNumber")
        public var phoneNumber: String

        public init(phoneNumber: String) {
            self.phoneNumber = phoneNumber
        }
    }
}
