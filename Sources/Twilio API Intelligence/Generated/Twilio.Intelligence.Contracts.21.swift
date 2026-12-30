public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioIntelligenceContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var controlPlane: TwilioIntelligenceContracts.API.V3.ControlPlane { get }
            var operatorResults: TwilioIntelligenceContracts.API.V3.OperatorResults { get }
            var conversations: TwilioIntelligenceContracts.API.V3.Conversations { get }
            var ruleExecutions: TwilioIntelligenceContracts.API.V3.RuleExecutions { get }
        }
    }
}

extension TwilioIntelligenceContracts.API.V3: HTTP.Interface {}
