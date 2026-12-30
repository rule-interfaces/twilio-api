public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioLookupsContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            var query: TwilioLookupsContracts.API.V2.Batch.Query { get }
        }
    }
}

extension TwilioLookupsContracts.API.V2.Batch: HTTP.Interface {}
