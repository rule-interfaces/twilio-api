public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioInsightsContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var voice: TwilioInsightsContracts.API.V1.Voice { get }
            var conferences: TwilioInsightsContracts.API.V1.Conferences { get }
            var video: TwilioInsightsContracts.API.V1.Video { get }
        }
    }
}

extension TwilioInsightsContracts.API.V1: HTTP.Interface {}
