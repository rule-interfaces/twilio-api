public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioTrusthubContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var a2PBrandRegistrations: TwilioTrusthubContracts.API.V1.A2PBrandRegistrations { get }
            var a2PCampaignRegistrations: TwilioTrusthubContracts.API.V1.A2PCampaignRegistrations { get }
            var complianceInquiries: TwilioTrusthubContracts.API.V1.ComplianceInquiries { get }
            var customerProfiles: TwilioTrusthubContracts.API.V1.CustomerProfiles { get }
            var endUsers: TwilioTrusthubContracts.API.V1.EndUsers { get }
            var endUserTypes: TwilioTrusthubContracts.API.V1.EndUserTypes { get }
            var policies: TwilioTrusthubContracts.API.V1.Policies { get }
            var supportingDocuments: TwilioTrusthubContracts.API.V1.SupportingDocuments { get }
            var supportingDocumentTypes: TwilioTrusthubContracts.API.V1.SupportingDocumentTypes { get }
            var trustProducts: TwilioTrusthubContracts.API.V1.TrustProducts { get }
        }
    }
}

extension TwilioTrusthubContracts.API.V1: HTTP.Interface {}
