public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioProxyContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var services: TwilioProxyContracts.API.V1.Services { get }
        }
    }
}

extension TwilioProxyContracts.API.V1: HTTP.Interface {}
