public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMessagingContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct A2p: A2p.Interface, Sendable {
        public protocol Interface {
            var brandRegistrations: TwilioMessagingContracts.API.V1.A2p.BrandRegistrations { get }
        }
    }
}

extension TwilioMessagingContracts.API.V1.A2p: HTTP.Interface {}
