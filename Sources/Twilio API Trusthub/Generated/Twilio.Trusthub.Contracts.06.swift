public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GB: GB.Interface, Sendable {
        public protocol Interface {
            var initialize: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize { get }
        }
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB: HTTP.Interface {}
