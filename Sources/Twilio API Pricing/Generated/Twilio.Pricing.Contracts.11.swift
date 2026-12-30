public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioPricingContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trunking: Trunking.Interface, Sendable {
        public protocol Interface {
            var countries: TwilioPricingContracts.API.V2.Trunking.Countries { get }
            var numbers: TwilioPricingContracts.API.V2.Trunking.Numbers { get }
        }
    }
}

extension TwilioPricingContracts.API.V2.Trunking: HTTP.Interface {}
