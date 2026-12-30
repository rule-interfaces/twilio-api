public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioChatContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            var channels: TwilioChatContracts.API.V3.Services.Channels { get }
        }
    }
}

extension TwilioChatContracts.API.V3.Services: HTTP.Interface {}
