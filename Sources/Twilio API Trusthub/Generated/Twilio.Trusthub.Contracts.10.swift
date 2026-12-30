public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tollfree: Tollfree.Interface, Sendable {
        public protocol Interface {
            var initialize: TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize { get }
        }
    }
}

extension TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree: HTTP.Interface {}
