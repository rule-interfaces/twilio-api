public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioContracts2.Accounts.SIP.Domains.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Registrations: Registrations.Interface, Sendable {
        public protocol Interface {
            var credentialListMappings: TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings { get }
        }
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations: HTTP.Interface {}
