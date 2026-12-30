public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioOrganizationsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var scim: TwilioOrganizationsContracts.API.Organizations.Scim { get }
            var accounts: TwilioOrganizationsContracts.API.Organizations.Accounts { get }
            var roleAssignments: TwilioOrganizationsContracts.API.Organizations.RoleAssignments { get }
        }
    }
}

extension TwilioOrganizationsContracts.API.Organizations: HTTP.Interface {}
