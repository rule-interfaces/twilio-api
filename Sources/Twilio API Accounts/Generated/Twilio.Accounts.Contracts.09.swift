public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioAccountsContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            var bulk: TwilioAccountsContracts.API.V1.Contacts.Bulk { get }
        }
    }
}

extension TwilioAccountsContracts.API.V1.Contacts: HTTP.Interface {}
