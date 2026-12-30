public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioIAMContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var keys: TwilioIAMContracts.API.V1.Keys { get }
            var roles: TwilioIAMContracts.API.V1.Roles { get }
            var token: TwilioIAMContracts.API.V1.Token { get }
            var account: TwilioIAMContracts.API.V1.Account { get }
        }
    }
}

extension TwilioIAMContracts.API.V1: HTTP.Interface {}
