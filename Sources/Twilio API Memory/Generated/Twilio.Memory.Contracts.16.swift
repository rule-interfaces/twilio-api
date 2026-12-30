public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioMemoryContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ControlPlane: ControlPlane.Interface, Sendable {
        public protocol Interface {
            var stores: TwilioMemoryContracts.API.V1.ControlPlane.Stores { get }
            var operations: TwilioMemoryContracts.API.V1.ControlPlane.Operations { get }
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane: HTTP.Interface {}
