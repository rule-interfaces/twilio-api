public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioIntelligenceContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v2: TwilioIntelligenceContracts.API.V2 { get }
            var v3: TwilioIntelligenceContracts.API.V3 { get }
        }
    }
}

extension TwilioIntelligenceContracts.API: HTTP.Interface {}
