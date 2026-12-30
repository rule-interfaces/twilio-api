public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioPreviewContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HostedNumbers: HostedNumbers.Interface, Sendable {
        public protocol Interface {
            var authorizationDocuments: TwilioPreviewContracts.API.HostedNumbers.AuthorizationDocuments { get }
            var hostedNumberOrders: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders { get }
        }
    }
}

extension TwilioPreviewContracts.API.HostedNumbers: HTTP.Interface {}
