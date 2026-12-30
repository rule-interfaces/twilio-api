public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioAccountsContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthTokens: AuthTokens.Interface, Sendable {
        public protocol Interface {
            var promote: TwilioAccountsContracts.API.V1.AuthTokens.Promote { get }
            var secondary: TwilioAccountsContracts.API.V1.AuthTokens.Secondary { get }
        }
    }
}

extension TwilioAccountsContracts.API.V1.AuthTokens: HTTP.Interface {}
