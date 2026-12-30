public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioServerlessContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioServerlessContracts.API.V1 { get }
        }
    }
}

extension TwilioServerlessContracts.API: HTTP.Interface {}
