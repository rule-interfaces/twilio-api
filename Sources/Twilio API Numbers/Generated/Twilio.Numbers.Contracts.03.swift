public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioNumbersContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HostedNumber: HostedNumber.Interface, Sendable {
        public protocol Interface {
            var eligibility: TwilioNumbersContracts.API.V1.HostedNumber.Eligibility { get }
        }
    }
}

extension TwilioNumbersContracts.API.V1.HostedNumber: HTTP.Interface {}
