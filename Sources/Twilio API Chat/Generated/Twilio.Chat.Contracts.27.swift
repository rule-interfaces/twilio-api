public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioChatContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioChatContracts.API.V1 { get }
            var v2: TwilioChatContracts.API.V2 { get }
            var v3: TwilioChatContracts.API.V3 { get }
        }
    }
}

extension TwilioChatContracts.API: HTTP.Interface {}
