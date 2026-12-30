public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioPricingContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioPricingContracts.API.V1 { get }
            var v2: TwilioPricingContracts.API.V2 { get }
        }
    }
}

extension TwilioPricingContracts.API: HTTP.Interface {}
