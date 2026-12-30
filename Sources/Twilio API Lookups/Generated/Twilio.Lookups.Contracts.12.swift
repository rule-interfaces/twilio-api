public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioLookupsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var phoneNumbers: TwilioLookupsContracts.API.V2.PhoneNumbers { get }
            var batch: TwilioLookupsContracts.API.V2.Batch { get }
            var jobs: TwilioLookupsContracts.API.V2.Jobs { get }
            var rateLimits: TwilioLookupsContracts.API.V2.RateLimits { get }
        }
    }
}

extension TwilioLookupsContracts.API.V2: HTTP.Interface {}
