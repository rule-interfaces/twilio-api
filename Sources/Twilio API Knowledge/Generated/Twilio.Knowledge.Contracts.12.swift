public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioKnowledgeContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioKnowledgeContracts.API.V1 { get }
            var v2: TwilioKnowledgeContracts.API.V2 { get }
        }
    }
}

extension TwilioKnowledgeContracts.API: HTTP.Interface {}
