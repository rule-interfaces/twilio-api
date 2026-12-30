public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioAccountsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var authTokens: TwilioAccountsContracts.API.V1.AuthTokens { get }
            var complianceSignals: TwilioAccountsContracts.API.V1.ComplianceSignals { get }
            var consents: TwilioAccountsContracts.API.V1.Consents { get }
            var contacts: TwilioAccountsContracts.API.V1.Contacts { get }
            var credentials: TwilioAccountsContracts.API.V1.Credentials { get }
            var messaging: TwilioAccountsContracts.API.V1.Messaging { get }
            var safeList: TwilioAccountsContracts.API.V1.SafeList { get }
        }
    }
}

extension TwilioAccountsContracts.API.V1: HTTP.Interface {}
