public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMessagingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var services: TwilioMessagingContracts.API.V1.Services { get }
            var a2p: TwilioMessagingContracts.API.V1.A2p { get }
            var deactivations: TwilioMessagingContracts.API.V1.Deactivations { get }
            var linkShortening: TwilioMessagingContracts.API.V1.LinkShortening { get }
            var tollfree: TwilioMessagingContracts.API.V1.Tollfree { get }
        }
    }
}

extension TwilioMessagingContracts.API.V1: HTTP.Interface {}
