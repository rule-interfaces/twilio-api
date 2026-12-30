public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Studio_Types

extension TwilioStudioContracts.API.V1.Flows.Engagements {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Context: Context.Interface, Sendable {
        public protocol Interface {
            func get(flowSid: String, engagementSid: String) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V1FlowEngagementContext
        }
    }
}

extension TwilioStudioContracts.API.V1.Flows.Engagements.Context: HTTP.Interface {}

extension TwilioStudioContracts.API.V1.Flows.Engagements.Context.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Flows"
        \.flowSid
        "Engagements"
        \.engagementSid
        "Context"
    }
}
