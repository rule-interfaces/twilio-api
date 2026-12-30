public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioChatContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var services: TwilioChatContracts.API.V3.Services { get }
        }
    }
}

extension TwilioChatContracts.API.V3: HTTP.Interface {}
