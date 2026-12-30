import Twilio_API_Numbers

extension Examples {
    static let numbers: [String: Reading] = [
        "numbers_v1 numbers.v1.bulk_eligibility": reading(Twilio.Numbers.V1BulkEligibility.self),
        "numbers_v1 numbers.v1.eligibility": reading(Twilio.Numbers.V1Eligibility.self),
        "numbers_v1 numbers.v1.porting_port_in": reading(Twilio.Numbers.V1PortingPortIn.self),
        "numbers_v1 numbers.v1.port_in_request_list": reading(Twilio.Numbers.V1PortInRequestList.self),
        "numbers_v1 numbers.v1.porting_port_in_phone_number": reading(Twilio.Numbers.V1PortingPortInPhoneNumber.self),
        "numbers_v1 numbers.v1.porting_portability": reading(Twilio.Numbers.V1PortingPortability.self),
        "numbers_v1 numbers.v1.porting_webhook_configuration": reading(Twilio.Numbers.V1PortingWebhookConfiguration.self),
        "numbers_v1 numbers.v1.porting_webhook_configuration_fetch": reading(Twilio.Numbers.V1PortingWebhookConfigurationFetch.self),
        "numbers_v1 numbers.v1.signing_request_configuration": reading(Twilio.Numbers.V1SigningRequestConfiguration.self),
        "numbers_v1 numbers.v1.create_embedded_registration_response": reading(Twilio.Numbers.V1CreateEmbeddedRegistrationResponse.self),
        "numbers_v1 numbers.v1.create_embedded_session_response": reading(Twilio.Numbers.V1CreateEmbeddedSessionResponse.self),
        "numbers_v2 numbers.v2.authorization_document": reading(Twilio.Numbers.V2AuthorizationDocument.self),
        "numbers_v2 numbers.v2.bulk_hosted_number_order": reading(Twilio.Numbers.V2BulkHostedNumberOrder.self),
        "numbers_v2 numbers.v2.regulatory_compliance.bundle": reading(Twilio.Numbers.V2RegulatoryComplianceBundle.self),
        "numbers_v2 numbers.v2.bundle_clone": reading(Twilio.Numbers.V2BundleClone.self),
        "numbers_v2 numbers.v2.regulatory_compliance.bundle.bundle_copy": reading(Twilio.Numbers.V2RegulatoryComplianceBundleCopy.self),
        "numbers_v2 numbers.v2.authorization_document.dependent_hosted_number_order": reading(Twilio.Numbers.V2AuthorizationDocumentDependentHostedNumberOrder.self),
        "numbers_v2 numbers.v2.regulatory_compliance.end_user": reading(Twilio.Numbers.V2RegulatoryComplianceEndUser.self),
        "numbers_v2 numbers.v2.regulatory_compliance.end_user_type": reading(Twilio.Numbers.V2RegulatoryComplianceEndUserType.self),
        "numbers_v2 numbers.v2.regulatory_compliance.bundle.evaluation": reading(Twilio.Numbers.V2RegulatoryComplianceBundleEvaluation.self),
        "numbers_v2 numbers.v2.hosted_number_order": reading(Twilio.Numbers.V2HostedNumberOrder.self),
        "numbers_v2 numbers.v2.regulatory_compliance.bundle.item_assignment": reading(Twilio.Numbers.V2RegulatoryComplianceBundleItemAssignment.self),
        "numbers_v2 numbers.v2.regulatory_compliance.regulation": reading(Twilio.Numbers.V2RegulatoryComplianceRegulation.self),
        "numbers_v2 numbers.v2.regulatory_compliance.bundle.replace_items": reading(Twilio.Numbers.V2RegulatoryComplianceBundleReplaceItems.self),
        "numbers_v2 numbers.v2.regulatory_compliance.supporting_document": reading(Twilio.Numbers.V2RegulatoryComplianceSupportingDocument.self),
        "numbers_v2 numbers.v2.regulatory_compliance.supporting_document_type": reading(Twilio.Numbers.V2RegulatoryComplianceSupportingDocumentType.self),
    ]
}
