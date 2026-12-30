public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioContracts2.Accounts.SIP.Domains.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calls: Calls.Interface, Sendable {
        public protocol Interface {
            var credentialListMappings: TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.CredentialListMappings { get }
            var ipAccessControlListMappings: TwilioContracts2.Accounts.SIP.Domains.Auth.Calls.IpAccessControlListMappings { get }
        }
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Auth.Calls: HTTP.Interface {}
