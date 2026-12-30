public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usecases: Usecases.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1Usecase
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.Usecases: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.Services.Usecases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services/Usecases"
    }
}
