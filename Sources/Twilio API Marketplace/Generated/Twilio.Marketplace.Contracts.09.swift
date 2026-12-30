public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMarketplaceContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioMarketplaceContracts.API.V1 { get }
        }
    }
}

extension TwilioMarketplaceContracts.API: HTTP.Interface {}
