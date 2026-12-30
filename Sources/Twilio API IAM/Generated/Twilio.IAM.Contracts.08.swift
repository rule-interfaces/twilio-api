public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioIAMContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioIAMContracts.API.V1 { get }
        }
    }
}

extension TwilioIAMContracts.API: HTTP.Interface {}
