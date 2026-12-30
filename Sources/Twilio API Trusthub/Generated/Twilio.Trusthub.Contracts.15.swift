public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Trusthub_Types

extension TwilioTrusthubContracts.API.V1.CustomerProfiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProvisionalCopy: ProvisionalCopy.Interface, Sendable {
        public protocol Interface {
            func get(customerProfileSid: String) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfileProvisionalCopy
            func create(customerProfileSid: String) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfileProvisionalCopy
        }
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.ProvisionalCopy: HTTP.Interface {}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.ProvisionalCopy.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/CustomerProfiles"
        \.customerProfileSid
        "ProvisionalCopy"
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.ProvisionalCopy.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/CustomerProfiles"
        \.customerProfileSid
        "ProvisionalCopy"
    }
}
