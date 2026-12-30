public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Verify_Types

extension TwilioVerifyContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Forms: Forms.Interface, Sendable {
        public protocol Interface {
            func get(formType: String) async throws(Twilio.Verify.Failure) -> Twilio.Verify.Form
        }
    }
}

extension TwilioVerifyContracts.API.V2.Forms: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.Forms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Forms"
        \.formType
    }
}
