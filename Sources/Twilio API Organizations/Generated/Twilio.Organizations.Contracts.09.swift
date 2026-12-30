public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioOrganizationsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var organizations: TwilioOrganizationsContracts.API.Organizations { get }
            var v1: TwilioOrganizationsContracts.API.V1 { get }
        }
    }
}

extension TwilioOrganizationsContracts.API: HTTP.Interface {}
