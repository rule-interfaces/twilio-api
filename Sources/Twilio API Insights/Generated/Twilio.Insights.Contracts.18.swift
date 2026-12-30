public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioInsightsContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Voice: Voice.Interface, Sendable {
        public protocol Interface {
            var reports: TwilioInsightsContracts.API.V2.Voice.Reports { get }
        }
    }
}

extension TwilioInsightsContracts.API.V2.Voice: HTTP.Interface {}
