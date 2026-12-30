public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMessagingContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LinkShortening: LinkShortening.Interface, Sendable {
        public protocol Interface {
            var domains: TwilioMessagingContracts.API.V1.LinkShortening.Domains { get }
            var messagingService: TwilioMessagingContracts.API.V1.LinkShortening.MessagingService { get }
            var messagingServices: TwilioMessagingContracts.API.V1.LinkShortening.MessagingServices { get }
        }
    }
}

extension TwilioMessagingContracts.API.V1.LinkShortening: HTTP.Interface {}
