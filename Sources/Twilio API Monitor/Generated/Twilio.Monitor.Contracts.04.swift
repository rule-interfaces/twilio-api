public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Monitor_Types

extension TwilioMonitorContracts.API.V2.Alarms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func update(sid: String, _ request: TwilioMonitorContracts.API.V2.Alarms.Status.Request.Update) async throws(Twilio.Monitor.Failure)
        }
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Status: HTTP.Interface {}

extension TwilioMonitorContracts.API.V2.Alarms.Status.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/Alarms"
        \.sid
        "status"
        HTTP.Body.json(TwilioMonitorContracts.API.V2.Alarms.Status.Request.Update.self)
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Status {
    public enum Request {}
}

extension TwilioMonitorContracts.API.V2.Alarms.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
