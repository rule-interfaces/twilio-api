public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Registration: Registration.Interface, Sendable {
        public protocol Interface {
            var regulatoryCompliance: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance { get }
        }
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration: HTTP.Interface {}
