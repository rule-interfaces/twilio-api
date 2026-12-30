public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioNumbersContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var hostedNumber: TwilioNumbersContracts.API.V2.HostedNumber { get }
            var regulatoryCompliance: TwilioNumbersContracts.API.V2.RegulatoryCompliance { get }
            var shortCodes: TwilioNumbersContracts.API.V2.ShortCodes { get }
        }
    }
}

extension TwilioNumbersContracts.API.V2: HTTP.Interface {}
