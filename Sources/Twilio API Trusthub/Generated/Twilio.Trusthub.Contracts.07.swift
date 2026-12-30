public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RegulatoryCompliance: RegulatoryCompliance.Interface, Sendable {
        public protocol Interface {
            var gb: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB { get }
        }
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance: HTTP.Interface {}
