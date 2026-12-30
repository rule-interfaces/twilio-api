public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioAccountsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioAccountsContracts.API.V1 { get }
        }
    }
}

extension TwilioAccountsContracts.API: HTTP.Interface {}
