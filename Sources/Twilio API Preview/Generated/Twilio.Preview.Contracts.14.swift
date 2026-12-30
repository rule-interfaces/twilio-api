public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioPreviewContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Wireless: Wireless.Interface, Sendable {
        public protocol Interface {
            var commands: TwilioPreviewContracts.API.Wireless.Commands { get }
            var ratePlans: TwilioPreviewContracts.API.Wireless.RatePlans { get }
            var sims: TwilioPreviewContracts.API.Wireless.Sims { get }
        }
    }
}

extension TwilioPreviewContracts.API.Wireless: HTTP.Interface {}
