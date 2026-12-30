public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioOAuthContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var authorize: TwilioOAuthContracts.API.V1.Authorize { get }
            var token: TwilioOAuthContracts.API.V1.Token { get }
        }
    }
}

extension TwilioOAuthContracts.API.V1: HTTP.Interface {}
