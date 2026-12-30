public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioNumbersContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HostedNumber: HostedNumber.Interface, Sendable {
        public protocol Interface {
            var authorizationDocuments: TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments { get }
            var orders: TwilioNumbersContracts.API.V2.HostedNumber.Orders { get }
        }
    }
}

extension TwilioNumbersContracts.API.V2.HostedNumber: HTTP.Interface {}
