public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioOrganizationsContracts.API.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scim: Scim.Interface, Sendable {
        public protocol Interface {
            var users: TwilioOrganizationsContracts.API.Organizations.Scim.Users { get }
        }
    }
}

extension TwilioOrganizationsContracts.API.Organizations.Scim: HTTP.Interface {}
