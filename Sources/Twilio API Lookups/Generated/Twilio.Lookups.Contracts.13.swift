public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioLookupsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioLookupsContracts.API.V1 { get }
            var v2: TwilioLookupsContracts.API.V2 { get }
        }
    }
}

extension TwilioLookupsContracts.API: HTTP.Interface {}
