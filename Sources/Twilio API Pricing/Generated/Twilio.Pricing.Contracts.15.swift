public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioPricingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var trunking: TwilioPricingContracts.API.V2.Trunking { get }
            var voice: TwilioPricingContracts.API.V2.Voice { get }
        }
    }
}

extension TwilioPricingContracts.API.V2: HTTP.Interface {}
