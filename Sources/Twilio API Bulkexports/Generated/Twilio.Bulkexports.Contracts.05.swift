public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioBulkexportsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var exports: TwilioBulkexportsContracts.API.V1.Exports { get }
        }
    }
}

extension TwilioBulkexportsContracts.API.V1: HTTP.Interface {}
