public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioBulkexportsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioBulkexportsContracts.API.V1 { get }
        }
    }
}

extension TwilioBulkexportsContracts.API: HTTP.Interface {}
