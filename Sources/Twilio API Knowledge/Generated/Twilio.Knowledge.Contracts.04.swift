public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioKnowledgeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var knowledge: TwilioKnowledgeContracts.API.V1.Knowledge { get }
        }
    }
}

extension TwilioKnowledgeContracts.API.V1: HTTP.Interface {}
