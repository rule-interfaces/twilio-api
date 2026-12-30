public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMonitorContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var alarms: TwilioMonitorContracts.API.V2.Alarms { get }
        }
    }
}

extension TwilioMonitorContracts.API.V2: HTTP.Interface {}
