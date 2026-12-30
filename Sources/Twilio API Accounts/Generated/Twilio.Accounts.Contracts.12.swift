public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioAccountsContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            var aws: TwilioAccountsContracts.API.V1.Credentials.AWS { get }
            var publicKeys: TwilioAccountsContracts.API.V1.Credentials.PublicKeys { get }
        }
    }
}

extension TwilioAccountsContracts.API.V1.Credentials: HTTP.Interface {}
