public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMonitorContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var alerts: TwilioMonitorContracts.API.V1.Alerts { get }
            var events: TwilioMonitorContracts.API.V1.Events { get }
        }
    }
}

extension TwilioMonitorContracts.API.V1: HTTP.Interface {}
