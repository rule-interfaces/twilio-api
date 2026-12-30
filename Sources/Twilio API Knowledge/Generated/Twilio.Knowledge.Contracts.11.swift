public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioKnowledgeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var knowledgeBases: TwilioKnowledgeContracts.API.V2.KnowledgeBases { get }
            var controlPlane: TwilioKnowledgeContracts.API.V2.ControlPlane { get }
        }
    }
}

extension TwilioKnowledgeContracts.API.V2: HTTP.Interface {}
