public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Content_Types

extension TwilioContentContracts.API.V1.Content {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApprovalRequests: ApprovalRequests.Interface, Sendable {
        public protocol Interface {
            var whatsapp: TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp { get }
            func get(contentSid: String) async throws(Twilio.Content.Failure) -> Twilio.Content.ContentApprovalFetch
        }
    }
}

extension TwilioContentContracts.API.V1.Content.ApprovalRequests: HTTP.Interface {}

extension TwilioContentContracts.API.V1.Content.ApprovalRequests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Content"
        \.contentSid
        "ApprovalRequests"
    }
}
