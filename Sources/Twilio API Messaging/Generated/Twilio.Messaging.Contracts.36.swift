public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMessagingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var indicators: TwilioMessagingContracts.API.V2.Indicators { get }
            var channels: TwilioMessagingContracts.API.V2.Channels { get }
            var linkShortening: TwilioMessagingContracts.API.V2.LinkShortening { get }
        }
    }
}

extension TwilioMessagingContracts.API.V2: HTTP.Interface {}
