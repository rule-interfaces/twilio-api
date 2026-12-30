public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMessagingContracts.API.V1.LinkShortening {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MessagingService: MessagingService.Interface, Sendable {
        public protocol Interface {
            var domainConfig: TwilioMessagingContracts.API.V1.LinkShortening.MessagingService.DomainConfig { get }
        }
    }
}

extension TwilioMessagingContracts.API.V1.LinkShortening.MessagingService: HTTP.Interface {}
