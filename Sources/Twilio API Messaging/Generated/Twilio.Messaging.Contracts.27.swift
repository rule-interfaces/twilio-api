public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMessagingContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tollfree: Tollfree.Interface, Sendable {
        public protocol Interface {
            var verifications: TwilioMessagingContracts.API.V1.Tollfree.Verifications { get }
        }
    }
}

extension TwilioMessagingContracts.API.V1.Tollfree: HTTP.Interface {}
