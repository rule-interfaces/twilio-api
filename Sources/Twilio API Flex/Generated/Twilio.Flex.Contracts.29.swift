public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Flex_Types

extension TwilioFlexContracts.API.V1.Account.Provision {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1ProvisioningStatus
        }
    }
}

extension TwilioFlexContracts.API.V1.Account.Provision.Status: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.Account.Provision.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/account/provision/status"
    }
}
