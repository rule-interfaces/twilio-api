public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioInsightsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var voice: TwilioInsightsContracts.API.V2.Voice { get }
        }
    }
}

extension TwilioInsightsContracts.API.V2: HTTP.Interface {}
