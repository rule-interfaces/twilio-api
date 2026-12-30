public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioTaskrouterContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioTaskrouterContracts.API.V1 { get }
        }
    }
}

extension TwilioTaskrouterContracts.API: HTTP.Interface {}
