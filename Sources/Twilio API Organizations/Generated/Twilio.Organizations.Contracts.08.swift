public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioOrganizationsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var authorize: TwilioOrganizationsContracts.API.V1.Authorize { get }
            var token: TwilioOrganizationsContracts.API.V1.Token { get }
        }
    }
}

extension TwilioOrganizationsContracts.API.V1: HTTP.Interface {}
