public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioPricingContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Voice: Voice.Interface, Sendable {
        public protocol Interface {
            var countries: TwilioPricingContracts.API.V1.Voice.Countries { get }
            var numbers: TwilioPricingContracts.API.V1.Voice.Numbers { get }
        }
    }
}

extension TwilioPricingContracts.API.V1.Voice: HTTP.Interface {}
