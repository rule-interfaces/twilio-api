public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Studio_Types

extension TwilioStudioContracts.API.V1.Flows.Executions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Context: Context.Interface, Sendable {
        public protocol Interface {
            func get(flowSid: String, executionSid: String) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V1FlowExecutionContext
        }
    }
}

extension TwilioStudioContracts.API.V1.Flows.Executions.Context: HTTP.Interface {}

extension TwilioStudioContracts.API.V1.Flows.Executions.Context.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Flows"
        \.flowSid
        "Executions"
        \.executionSid
        "Context"
    }
}
