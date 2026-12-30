public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Serverless_Types

extension TwilioServerlessContracts.API.V1.Services.Functions.Versions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(serviceSid: String, functionSid: String, sid: String) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceFunctionVersionContent
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Functions.Versions.Content: HTTP.Interface {}

extension TwilioServerlessContracts.API.V1.Services.Functions.Versions.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Functions"
        \.functionSid
        "Versions"
        \.sid
        "Content"
    }
}
