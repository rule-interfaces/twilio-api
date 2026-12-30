public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioTrunkingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var trunks: TwilioTrunkingContracts.API.V1.Trunks { get }
        }
    }
}

extension TwilioTrunkingContracts.API.V1: HTTP.Interface {}
