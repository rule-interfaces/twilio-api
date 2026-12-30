public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioProxyContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioProxyContracts.API.V1 { get }
        }
    }
}

extension TwilioProxyContracts.API: HTTP.Interface {}
