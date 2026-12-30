public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioIAMContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            var permissions: TwilioIAMContracts.API.V1.Roles.Permissions { get }
        }
    }
}

extension TwilioIAMContracts.API.V1.Roles: HTTP.Interface {}
