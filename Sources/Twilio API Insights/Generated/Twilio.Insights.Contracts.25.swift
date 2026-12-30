public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioInsightsContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InsightsDomains: InsightsDomains.Interface, Sendable {
        public protocol Interface {
            var conversations: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations { get }
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains: HTTP.Interface {}
