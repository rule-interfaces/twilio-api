public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioChatContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var services: TwilioChatContracts.API.V1.Services { get }
            var credentials: TwilioChatContracts.API.V1.Credentials { get }
        }
    }
}

extension TwilioChatContracts.API.V1: HTTP.Interface {}
