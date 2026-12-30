public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMessagingContracts.API.V2.LinkShortening {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var certificate: TwilioMessagingContracts.API.V2.LinkShortening.Domains.Certificate { get }
        }
    }
}

extension TwilioMessagingContracts.API.V2.LinkShortening.Domains: HTTP.Interface {}
