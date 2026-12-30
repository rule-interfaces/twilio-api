public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioPreviewContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var hostedNumbers: TwilioPreviewContracts.API.HostedNumbers { get }
            var marketplace: TwilioPreviewContracts.API.Marketplace { get }
            var wireless: TwilioPreviewContracts.API.Wireless { get }
        }
    }
}

extension TwilioPreviewContracts.API: HTTP.Interface {}
