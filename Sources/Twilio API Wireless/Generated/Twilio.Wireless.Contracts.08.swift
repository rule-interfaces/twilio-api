public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioWirelessContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioWirelessContracts.API.V1 { get }
        }
    }
}

extension TwilioWirelessContracts.API: HTTP.Interface {}
