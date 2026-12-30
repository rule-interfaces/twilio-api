public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMemoryContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var stores: TwilioMemoryContracts.API.V1.Stores { get }
            var controlPlane: TwilioMemoryContracts.API.V1.ControlPlane { get }
        }
    }
}

extension TwilioMemoryContracts.API.V1: HTTP.Interface {}
