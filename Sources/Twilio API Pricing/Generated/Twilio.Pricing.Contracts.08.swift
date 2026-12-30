public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioPricingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var messaging: TwilioPricingContracts.API.V1.Messaging { get }
            var phoneNumbers: TwilioPricingContracts.API.V1.PhoneNumbers { get }
            var voice: TwilioPricingContracts.API.V1.Voice { get }
        }
    }
}

extension TwilioPricingContracts.API.V1: HTTP.Interface {}
