public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioIntelligenceContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ControlPlane: ControlPlane.Interface, Sendable {
        public protocol Interface {
            var configurations: TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations { get }
            var operators: TwilioIntelligenceContracts.API.V3.ControlPlane.Operators { get }
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane: HTTP.Interface {}
