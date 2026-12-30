public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioTrusthubContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ComplianceInquiries: ComplianceInquiries.Interface, Sendable {
        public protocol Interface {
            var customers: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers { get }
            var registration: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration { get }
            var tollfree: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree { get }
        }
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries: HTTP.Interface {}
