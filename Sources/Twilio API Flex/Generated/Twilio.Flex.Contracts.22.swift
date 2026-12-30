public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Flex_Types

extension TwilioFlexContracts.API.V1.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserRoles: UserRoles.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsUserRoles
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.UserRoles: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.Insights.UserRoles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Insights/UserRoles"
    }
}
