public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioAccountsContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Consents: Consents.Interface, Sendable {
        public protocol Interface {
            var bulk: TwilioAccountsContracts.API.V1.Consents.Bulk { get }
        }
    }
}

extension TwilioAccountsContracts.API.V1.Consents: HTTP.Interface {}
