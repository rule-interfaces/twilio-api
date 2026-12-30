public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioIAMContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Account: Account.Interface, Sendable {
        public protocol Interface {
            var oAuthApps: TwilioIAMContracts.API.V1.Account.OAuthApps { get }
        }
    }
}

extension TwilioIAMContracts.API.V1.Account: HTTP.Interface {}
