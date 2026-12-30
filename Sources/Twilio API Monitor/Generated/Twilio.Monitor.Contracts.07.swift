public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMonitorContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioMonitorContracts.API.V1 { get }
            var v2: TwilioMonitorContracts.API.V2 { get }
        }
    }
}

extension TwilioMonitorContracts.API: HTTP.Interface {}
