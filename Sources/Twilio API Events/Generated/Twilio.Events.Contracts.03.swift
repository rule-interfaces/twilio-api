public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Events_Types

extension TwilioEventsContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schemas: Schemas.Interface, Sendable {
        public protocol Interface {
            var versions: TwilioEventsContracts.API.V1.Schemas.Versions { get }
            func get(id: String) async throws(Twilio.Events.Failure) -> Twilio.Events.Schema
        }
    }
}

extension TwilioEventsContracts.API.V1.Schemas: HTTP.Interface {}

extension TwilioEventsContracts.API.V1.Schemas.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Schemas"
        \.id
    }
}
