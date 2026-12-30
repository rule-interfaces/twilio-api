public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMessagingContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            var senders: TwilioMessagingContracts.API.V2.Channels.Senders { get }
        }
    }
}

extension TwilioMessagingContracts.API.V2.Channels: HTTP.Interface {}
