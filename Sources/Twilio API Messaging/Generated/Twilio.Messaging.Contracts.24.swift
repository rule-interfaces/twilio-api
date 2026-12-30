public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMessagingContracts.API.V1.LinkShortening {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MessagingServices: MessagingServices.Interface, Sendable {
        public protocol Interface {
            var domain: TwilioMessagingContracts.API.V1.LinkShortening.MessagingServices.Domain { get }
        }
    }
}

extension TwilioMessagingContracts.API.V1.LinkShortening.MessagingServices: HTTP.Interface {}
