public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioInsightsContracts.API.V3.InsightsDomains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversations: Conversations.Interface, Sendable {
        public protocol Interface {
            var query: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Query { get }
            var metadata: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.Metadata { get }
            var queryJobs: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs { get }
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations: HTTP.Interface {}
