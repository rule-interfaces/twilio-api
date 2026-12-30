public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMessagingContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LinkShortening: LinkShortening.Interface, Sendable {
        public protocol Interface {
            var domains: TwilioMessagingContracts.API.V2.LinkShortening.Domains { get }
        }
    }
}

extension TwilioMessagingContracts.API.V2.LinkShortening: HTTP.Interface {}
