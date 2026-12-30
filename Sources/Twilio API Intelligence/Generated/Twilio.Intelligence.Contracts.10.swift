public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Intelligence_Types

extension TwilioIntelligenceContracts.API.V2.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operators: Operators.Interface, Sendable {
        public protocol Interface {
            func create(serviceSid: String, operatorSid: String) async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.OperatorAttachment
            func delete(serviceSid: String, operatorSid: String) async throws(Twilio.Intelligence.Failure)
            func get(serviceSid: String) async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.OperatorAttachments
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Operators: HTTP.Interface {}

extension TwilioIntelligenceContracts.API.V2.Services.Operators.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Operators"
        \.operatorSid
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Operators.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Services"
        \.serviceSid
        "Operators"
        \.operatorSid
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Operators.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Operators"
    }
}
