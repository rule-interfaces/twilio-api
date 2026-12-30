public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioIntelligenceContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var operators: TwilioIntelligenceContracts.API.V2.Operators { get }
            var transcripts: TwilioIntelligenceContracts.API.V2.Transcripts { get }
            var services: TwilioIntelligenceContracts.API.V2.Services { get }
            var operatorTypes: TwilioIntelligenceContracts.API.V2.OperatorTypes { get }
        }
    }
}

extension TwilioIntelligenceContracts.API.V2: HTTP.Interface {}
