public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioIPMessagingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var services: TwilioIPMessagingContracts.API.V1.Services { get }
            var credentials: TwilioIPMessagingContracts.API.V1.Credentials { get }
        }
    }
}

extension TwilioIPMessagingContracts.API.V1: HTTP.Interface {}
