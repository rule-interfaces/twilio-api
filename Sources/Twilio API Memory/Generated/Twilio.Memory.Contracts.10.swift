public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMemoryContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stores: Stores.Interface, Sendable {
        public protocol Interface {
            var profiles: TwilioMemoryContracts.API.V1.Stores.Profiles { get }
        }
    }
}

extension TwilioMemoryContracts.API.V1.Stores: HTTP.Interface {}
