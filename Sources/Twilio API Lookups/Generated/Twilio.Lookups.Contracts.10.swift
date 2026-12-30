public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioLookupsContracts.API.V2.RateLimits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            var bucket: TwilioLookupsContracts.API.V2.RateLimits.Fields.Bucket { get }
        }
    }
}

extension TwilioLookupsContracts.API.V2.RateLimits.Fields: HTTP.Interface {}
