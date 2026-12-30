public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioTaskrouterContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var workspaces: TwilioTaskrouterContracts.API.V1.Workspaces { get }
        }
    }
}

extension TwilioTaskrouterContracts.API.V1: HTTP.Interface {}
