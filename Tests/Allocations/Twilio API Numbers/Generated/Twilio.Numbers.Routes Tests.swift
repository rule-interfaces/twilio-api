#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_API_Numbers

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioNumbersContracts.API.V1.HostedNumber.Eligibility.Bulk.Create.route", expected: 2) {
                Benchmark.consume(TwilioNumbersContracts.API.V1.HostedNumber.Eligibility.Bulk.Create.route)
            }
            Self.record("TwilioNumbersContracts.API.V1.HostedNumber.Eligibility.Bulk.Get.route", expected: 2) {
                Benchmark.consume(TwilioNumbersContracts.API.V1.HostedNumber.Eligibility.Bulk.Get.route)
            }
            Self.record("TwilioNumbersContracts.API.V1.HostedNumber.Eligibility.Create.route", expected: 2) { Benchmark.consume(TwilioNumbersContracts.API.V1.HostedNumber.Eligibility.Create.route) }
            Self.record("TwilioNumbersContracts.API.V1.Porting.PortIn.PortInRequests.List.route", expected: 2) {
                Benchmark.consume(TwilioNumbersContracts.API.V1.Porting.PortIn.PortInRequests.List.route)
            }
            Self.record("TwilioNumbersContracts.API.V1.Porting.PortIn.PhoneNumber.Get.route", expected: 3) { Benchmark.consume(TwilioNumbersContracts.API.V1.Porting.PortIn.PhoneNumber.Get.route) }
            Self.record("TwilioNumbersContracts.API.V1.Porting.PortIn.PhoneNumber.Delete.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V1.Porting.PortIn.PhoneNumber.Delete.route)
            }
            Self.record("TwilioNumbersContracts.API.V1.Porting.PortIn.Create.route", expected: 2) { Benchmark.consume(TwilioNumbersContracts.API.V1.Porting.PortIn.Create.route) }
            Self.record("TwilioNumbersContracts.API.V1.Porting.PortIn.Get.route", expected: 3) { Benchmark.consume(TwilioNumbersContracts.API.V1.Porting.PortIn.Get.route) }
            Self.record("TwilioNumbersContracts.API.V1.Porting.PortIn.Delete.route", expected: 2) { Benchmark.consume(TwilioNumbersContracts.API.V1.Porting.PortIn.Delete.route) }
            Self.record("TwilioNumbersContracts.API.V1.Porting.Portability.PhoneNumber.Get.route", expected: 2) {
                Benchmark.consume(TwilioNumbersContracts.API.V1.Porting.Portability.PhoneNumber.Get.route)
            }
            Self.record("TwilioNumbersContracts.API.V1.Porting.Configuration.Webhook.Get.route", expected: 2) {
                Benchmark.consume(TwilioNumbersContracts.API.V1.Porting.Configuration.Webhook.Get.route)
            }
            Self.record("TwilioNumbersContracts.API.V1.Porting.Configuration.Webhook.Create.route", expected: 2) {
                Benchmark.consume(TwilioNumbersContracts.API.V1.Porting.Configuration.Webhook.Create.route)
            }
            Self.record("TwilioNumbersContracts.API.V1.Porting.Configuration.Webhook.Delete.route", expected: 2) {
                Benchmark.consume(TwilioNumbersContracts.API.V1.Porting.Configuration.Webhook.Delete.route)
            }
            Self.record("TwilioNumbersContracts.API.V1.SigningRequest.Configuration.List.route", expected: 2) {
                Benchmark.consume(TwilioNumbersContracts.API.V1.SigningRequest.Configuration.List.route)
            }
            Self.record("TwilioNumbersContracts.API.V1.SigningRequest.Configuration.Create.route", expected: 2) {
                Benchmark.consume(TwilioNumbersContracts.API.V1.SigningRequest.Configuration.Create.route)
            }
            Self.record("TwilioNumbersContracts.API.V1.SenderIdRegistrations.Create.route", expected: 3) { Benchmark.consume(TwilioNumbersContracts.API.V1.SenderIdRegistrations.Create.route) }
            Self.record("TwilioNumbersContracts.API.V1.SenderIdRegistrations.CreateEmbeddedSession.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V1.SenderIdRegistrations.CreateEmbeddedSession.route)
            }
            Self.record("TwilioNumbersContracts.API.V1.CallerIds.SmsVerifications.Create.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V1.CallerIds.SmsVerifications.Create.route)
            }
            Self.record("TwilioNumbersContracts.API.V1.CallerIds.SmsVerificationChecks.Create.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V1.CallerIds.SmsVerificationChecks.Create.route)
            }
            Self.record("TwilioNumbersContracts.API.V1.CallerIds.VoiceVerifications.Create.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V1.CallerIds.VoiceVerifications.Create.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.List.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.DependentHostedNumberOrders.List.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.List.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.List.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Create.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Create.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Get.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Get.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Delete.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.HostedNumber.AuthorizationDocuments.Delete.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.HostedNumber.Orders.Bulk.Get.route", expected: 2) { Benchmark.consume(TwilioNumbersContracts.API.V2.HostedNumber.Orders.Bulk.Get.route) }
            Self.record("TwilioNumbersContracts.API.V2.HostedNumber.Orders.Bulk.Create.route", expected: 2) { Benchmark.consume(TwilioNumbersContracts.API.V2.HostedNumber.Orders.Bulk.Create.route) }
            Self.record("TwilioNumbersContracts.API.V2.HostedNumber.Orders.Get.route", expected: 2) { Benchmark.consume(TwilioNumbersContracts.API.V2.HostedNumber.Orders.Get.route) }
            Self.record("TwilioNumbersContracts.API.V2.HostedNumber.Orders.Update.route", expected: 3) { Benchmark.consume(TwilioNumbersContracts.API.V2.HostedNumber.Orders.Update.route) }
            Self.record("TwilioNumbersContracts.API.V2.HostedNumber.Orders.Delete.route", expected: 2) { Benchmark.consume(TwilioNumbersContracts.API.V2.HostedNumber.Orders.Delete.route) }
            Self.record("TwilioNumbersContracts.API.V2.HostedNumber.Orders.List.route", expected: 2) { Benchmark.consume(TwilioNumbersContracts.API.V2.HostedNumber.Orders.List.route) }
            Self.record("TwilioNumbersContracts.API.V2.HostedNumber.Orders.Create.route", expected: 2) { Benchmark.consume(TwilioNumbersContracts.API.V2.HostedNumber.Orders.Create.route) }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Copies.List.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Copies.List.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Copies.Create.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Copies.Create.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Evaluations.List.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Evaluations.List.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Evaluations.Create.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Evaluations.Create.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Evaluations.Get.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Evaluations.Get.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.List.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.List.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Create.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Create.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Get.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Get.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Delete.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Delete.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.List.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.List.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Create.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Create.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.CreateClone.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.CreateClone.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ReplaceItems.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ReplaceItems.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Get.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Get.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Update.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Update.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Delete.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Delete.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUsers.List.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUsers.List.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUsers.Create.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUsers.Create.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUsers.Get.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUsers.Get.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUsers.Update.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUsers.Update.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUsers.Delete.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUsers.Delete.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUserTypes.List.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUserTypes.List.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUserTypes.Get.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.EndUserTypes.Get.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Regulations.List.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Regulations.List.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.Regulations.Get.route", expected: 3) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Regulations.Get.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocuments.List.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocuments.List.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocuments.Create.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocuments.Create.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocuments.Get.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocuments.Get.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocuments.Update.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocuments.Update.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocuments.Delete.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocuments.Delete.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocumentTypes.List.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocumentTypes.List.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocumentTypes.Get.route", expected: 4) {
                Benchmark.consume(TwilioNumbersContracts.API.V2.RegulatoryCompliance.SupportingDocumentTypes.Get.route)
            }
            Self.record("TwilioNumbersContracts.API.V2.ShortCodes.Applications.List.route", expected: 2) { Benchmark.consume(TwilioNumbersContracts.API.V2.ShortCodes.Applications.List.route) }
            Self.record("TwilioNumbersContracts.API.V2.ShortCodes.Applications.Create.route", expected: 2) { Benchmark.consume(TwilioNumbersContracts.API.V2.ShortCodes.Applications.Create.route) }
            Self.record("TwilioNumbersContracts.API.V2.ShortCodes.Applications.Get.route", expected: 2) { Benchmark.consume(TwilioNumbersContracts.API.V2.ShortCodes.Applications.Get.route) }
        }
    }
#endif
