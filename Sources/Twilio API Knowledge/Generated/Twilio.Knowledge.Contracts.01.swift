public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Knowledge_Types

extension TwilioKnowledgeContracts.API.V1.Knowledge {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Twilio.Knowledge.Failure) -> Twilio.Knowledge.ServiceKnowledgeStatus
        }
    }
}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Status: HTTP.Interface {}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Knowledge"
        \.id
        "Status"
    }
}
