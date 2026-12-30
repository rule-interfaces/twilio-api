public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioInsightsContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Video: Video.Interface, Sendable {
        public protocol Interface {
            var rooms: TwilioInsightsContracts.API.V1.Video.Rooms { get }
        }
    }
}

extension TwilioInsightsContracts.API.V1.Video: HTTP.Interface {}
