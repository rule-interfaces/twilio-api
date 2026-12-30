public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioInsightsContracts.API.V2.Voice.Reports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PhoneNumbers: PhoneNumbers.Interface, Sendable {
        public protocol Interface {
            var inbound: TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Inbound { get }
            var outbound: TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers.Outbound { get }
        }
    }
}

extension TwilioInsightsContracts.API.V2.Voice.Reports.PhoneNumbers: HTTP.Interface {}
