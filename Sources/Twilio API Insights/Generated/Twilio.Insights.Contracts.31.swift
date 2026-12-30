public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioInsightsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v1: TwilioInsightsContracts.API.V1 { get }
            var v2: TwilioInsightsContracts.API.V2 { get }
            var v3: TwilioInsightsContracts.API.V3 { get }
        }
    }
}

extension TwilioInsightsContracts.API: HTTP.Interface {}
