public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioContracts2.Accounts.SIP.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var calls: TwilioContracts2.Accounts.SIP.Domains.Auth.Calls { get }
            var registrations: TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations { get }
        }
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Auth: HTTP.Interface {}
