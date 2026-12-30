public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioPricingContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messaging: Messaging.Interface, Sendable {
        public protocol Interface {
            var countries: TwilioPricingContracts.API.V1.Messaging.Countries { get }
        }
    }
}

extension TwilioPricingContracts.API.V1.Messaging: HTTP.Interface {}
