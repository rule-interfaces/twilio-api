public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioIPMessagingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var services: TwilioIPMessagingContracts.API.V2.Services { get }
            var credentials: TwilioIPMessagingContracts.API.V2.Credentials { get }
        }
    }
}

extension TwilioIPMessagingContracts.API.V2: HTTP.Interface {}
