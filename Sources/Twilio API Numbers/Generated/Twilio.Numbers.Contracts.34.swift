public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioNumbersContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RegulatoryCompliance: RegulatoryCompliance.Interface, Sendable {
        public protocol Interface {
            var bundles: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles { get }
            var endUsers: TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUsers { get }
            var endUserTypes: TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUserTypes { get }
            var regulations: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Regulations { get }
            var supportingDocuments: TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocuments { get }
            var supportingDocumentTypes: TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocumentTypes { get }
        }
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance: HTTP.Interface {}
