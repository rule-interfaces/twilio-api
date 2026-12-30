public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMemoryContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioMemoryContracts.API.V1 { get }
        }
    }
}

extension TwilioMemoryContracts.API: HTTP.Interface {}
