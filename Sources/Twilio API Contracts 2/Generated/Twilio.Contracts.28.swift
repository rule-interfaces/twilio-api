public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SIP: SIP.Interface, Sendable {
        public protocol Interface {
            var domains: TwilioContracts2.Accounts.SIP.Domains { get }
            var credentialLists: TwilioContracts2.Accounts.SIP.CredentialLists { get }
            var ipAccessControlLists: TwilioContracts2.Accounts.SIP.IpAccessControlLists { get }
        }
    }
}

extension TwilioContracts2.Accounts.SIP: HTTP.Interface {}
