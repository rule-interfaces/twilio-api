public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Flex_Types

extension TwilioFlexContracts.API.V1.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Session: Session.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsSession
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.Session: HTTP.Interface {}

extension TwilioFlexContracts.API.V1.Insights.Session.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Insights/Session"
    }
}
