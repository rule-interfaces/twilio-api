#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Trusthub

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioTrusthubContracts.API.V1.A2PBrandRegistrations.Create.route", expected: 3) { Benchmark.consume(TwilioTrusthubContracts.API.V1.A2PBrandRegistrations.Create.route) }
            Self.record("TwilioTrusthubContracts.API.V1.A2PBrandRegistrations.CreateEmbeddedSession.route", expected: 4) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.A2PBrandRegistrations.CreateEmbeddedSession.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.A2PCampaignRegistrations.Create.route", expected: 3) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.A2PCampaignRegistrations.Create.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.A2PCampaignRegistrations.CreateEmbeddedSession.route", expected: 4) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.A2PCampaignRegistrations.CreateEmbeddedSession.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.Initialize.Create.route", expected: 3) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.Initialize.Create.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.InitializeCustomerId.route", expected: 4) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.ComplianceInquiries.Customers.InitializeCustomerId.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.CreateRequest.route", expected: 4) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.CreateRequest.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.CreateRegistrationId.route", expected: 5) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.ComplianceInquiries.Registration.RegulatoryCompliance.GB.Initialize.CreateRegistrationId.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize.Create.route", expected: 3) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.ComplianceInquiries.Tollfree.Initialize.Create.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.List.route", expected: 4) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.List.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Create.route", expected: 4) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Create.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Get.route", expected: 4) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Get.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Delete.route", expected: 4) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Delete.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.List.route", expected: 4) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.List.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Create.route", expected: 4) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Create.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Get.route", expected: 4) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Get.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Delete.route", expected: 4) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Delete.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.Evaluations.List.route", expected: 4) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.Evaluations.List.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.Evaluations.Create.route", expected: 4) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.Evaluations.Create.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.Evaluations.Get.route", expected: 4) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.Evaluations.Get.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.ProvisionalCopy.Get.route", expected: 4) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.ProvisionalCopy.Get.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.ProvisionalCopy.Create.route", expected: 4) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.ProvisionalCopy.Create.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.List.route", expected: 3) { Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.List.route) }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.Create.route", expected: 3) { Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.Create.route) }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.Get.route", expected: 3) { Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.Get.route) }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.Update.route", expected: 3) { Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.Update.route) }
            Self.record("TwilioTrusthubContracts.API.V1.CustomerProfiles.Delete.route", expected: 3) { Benchmark.consume(TwilioTrusthubContracts.API.V1.CustomerProfiles.Delete.route) }
            Self.record("TwilioTrusthubContracts.API.V1.EndUsers.List.route", expected: 2) { Benchmark.consume(TwilioTrusthubContracts.API.V1.EndUsers.List.route) }
            Self.record("TwilioTrusthubContracts.API.V1.EndUsers.Create.route", expected: 2) { Benchmark.consume(TwilioTrusthubContracts.API.V1.EndUsers.Create.route) }
            Self.record("TwilioTrusthubContracts.API.V1.EndUsers.Get.route", expected: 2) { Benchmark.consume(TwilioTrusthubContracts.API.V1.EndUsers.Get.route) }
            Self.record("TwilioTrusthubContracts.API.V1.EndUsers.Update.route", expected: 2) { Benchmark.consume(TwilioTrusthubContracts.API.V1.EndUsers.Update.route) }
            Self.record("TwilioTrusthubContracts.API.V1.EndUsers.Delete.route", expected: 2) { Benchmark.consume(TwilioTrusthubContracts.API.V1.EndUsers.Delete.route) }
            Self.record("TwilioTrusthubContracts.API.V1.EndUserTypes.List.route", expected: 2) { Benchmark.consume(TwilioTrusthubContracts.API.V1.EndUserTypes.List.route) }
            Self.record("TwilioTrusthubContracts.API.V1.EndUserTypes.Get.route", expected: 2) { Benchmark.consume(TwilioTrusthubContracts.API.V1.EndUserTypes.Get.route) }
            Self.record("TwilioTrusthubContracts.API.V1.Policies.List.route", expected: 2) { Benchmark.consume(TwilioTrusthubContracts.API.V1.Policies.List.route) }
            Self.record("TwilioTrusthubContracts.API.V1.Policies.Get.route", expected: 2) { Benchmark.consume(TwilioTrusthubContracts.API.V1.Policies.Get.route) }
            Self.record("TwilioTrusthubContracts.API.V1.SupportingDocuments.List.route", expected: 3) { Benchmark.consume(TwilioTrusthubContracts.API.V1.SupportingDocuments.List.route) }
            Self.record("TwilioTrusthubContracts.API.V1.SupportingDocuments.Create.route", expected: 3) { Benchmark.consume(TwilioTrusthubContracts.API.V1.SupportingDocuments.Create.route) }
            Self.record("TwilioTrusthubContracts.API.V1.SupportingDocuments.Get.route", expected: 3) { Benchmark.consume(TwilioTrusthubContracts.API.V1.SupportingDocuments.Get.route) }
            Self.record("TwilioTrusthubContracts.API.V1.SupportingDocuments.Update.route", expected: 3) { Benchmark.consume(TwilioTrusthubContracts.API.V1.SupportingDocuments.Update.route) }
            Self.record("TwilioTrusthubContracts.API.V1.SupportingDocuments.Delete.route", expected: 3) { Benchmark.consume(TwilioTrusthubContracts.API.V1.SupportingDocuments.Delete.route) }
            Self.record("TwilioTrusthubContracts.API.V1.SupportingDocumentTypes.List.route", expected: 3) { Benchmark.consume(TwilioTrusthubContracts.API.V1.SupportingDocumentTypes.List.route) }
            Self.record("TwilioTrusthubContracts.API.V1.SupportingDocumentTypes.Get.route", expected: 3) { Benchmark.consume(TwilioTrusthubContracts.API.V1.SupportingDocumentTypes.Get.route) }
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.ChannelEndpointAssignments.List.route", expected: 3) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.ChannelEndpointAssignments.List.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.ChannelEndpointAssignments.Create.route", expected: 3) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.ChannelEndpointAssignments.Create.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.ChannelEndpointAssignments.Get.route", expected: 3) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.ChannelEndpointAssignments.Get.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.ChannelEndpointAssignments.Delete.route", expected: 3) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.ChannelEndpointAssignments.Delete.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.EntityAssignments.List.route", expected: 3) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.EntityAssignments.List.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.EntityAssignments.Create.route", expected: 3) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.EntityAssignments.Create.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.EntityAssignments.Get.route", expected: 3) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.EntityAssignments.Get.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.EntityAssignments.Delete.route", expected: 3) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.EntityAssignments.Delete.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.List.route", expected: 3) { Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.List.route) }
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Create.route", expected: 3) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Create.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Get.route", expected: 3) { Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Get.route) }
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.ProvisionalCopy.Get.route", expected: 3) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.ProvisionalCopy.Get.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.ProvisionalCopy.Create.route", expected: 3) {
                Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.ProvisionalCopy.Create.route)
            }
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.List.route", expected: 2) { Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.List.route) }
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.Create.route", expected: 2) { Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.Create.route) }
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.Get.route", expected: 2) { Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.Get.route) }
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.Update.route", expected: 2) { Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.Update.route) }
            Self.record("TwilioTrusthubContracts.API.V1.TrustProducts.Delete.route", expected: 2) { Benchmark.consume(TwilioTrusthubContracts.API.V1.TrustProducts.Delete.route) }
        }
    }
#endif
