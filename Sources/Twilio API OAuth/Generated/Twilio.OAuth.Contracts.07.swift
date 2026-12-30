public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioOAuthContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioOAuthContracts.API.V1 { get }
            var v2: TwilioOAuthContracts.API.V2 { get }
        }
    }
}

extension TwilioOAuthContracts.API: HTTP.Interface {}
