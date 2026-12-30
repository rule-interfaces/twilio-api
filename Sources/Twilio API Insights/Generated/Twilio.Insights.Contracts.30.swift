public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioInsightsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V3: V3.Interface, Sendable {
        public protocol Interface {
            var insightsDomains: TwilioInsightsContracts.API.V3.InsightsDomains { get }
            var controlPlane: TwilioInsightsContracts.API.V3.ControlPlane { get }
        }
    }
}

extension TwilioInsightsContracts.API.V3: HTTP.Interface {}
