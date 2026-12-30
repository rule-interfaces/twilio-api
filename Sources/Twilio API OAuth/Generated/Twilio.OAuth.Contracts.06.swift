public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioOAuthContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var token: TwilioOAuthContracts.API.V2.Token { get }
            var authorize: TwilioOAuthContracts.API.V2.Authorize { get }
        }
    }
}

extension TwilioOAuthContracts.API.V2: HTTP.Interface {}
