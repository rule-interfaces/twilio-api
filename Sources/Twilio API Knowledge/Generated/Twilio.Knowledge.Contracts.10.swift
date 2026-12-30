public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioKnowledgeContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ControlPlane: ControlPlane.Interface, Sendable {
        public protocol Interface {
            var knowledgeBases: TwilioKnowledgeContracts.API.V2.ControlPlane.KnowledgeBases { get }
            var operations: TwilioKnowledgeContracts.API.V2.ControlPlane.Operations { get }
        }
    }
}

extension TwilioKnowledgeContracts.API.V2.ControlPlane: HTTP.Interface {}
