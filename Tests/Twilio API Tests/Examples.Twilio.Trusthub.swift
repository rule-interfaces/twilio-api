import Twilio_API_Trusthub

extension Examples {
    static let trusthub: [String: Reading] = [
        "trusthub_v1 trusthub.v1.a2p_embedded_session": reading(Twilio.Trusthub.A2pEmbeddedSession.self),
        "trusthub_v1 trusthub.v1.compliance_inquiry": reading(Twilio.Trusthub.ComplianceInquiry.self),
        "trusthub_v1 trusthub.v1.compliance_registration": reading(Twilio.Trusthub.ComplianceRegistration.self),
        "trusthub_v1 trusthub.v1.compliance_tollfree_inquiry": reading(Twilio.Trusthub.ComplianceTollfreeInquiry.self),
        "trusthub_v1 trusthub.v1.customer_profile": reading(Twilio.Trusthub.CustomerProfile.self),
        "trusthub_v1 trusthub.v1.customer_profile.customer_profile_channel_endpoint_assignment": reading(Twilio.Trusthub.CustomerProfileChannelEndpointAssignment.self),
        "trusthub_v1 trusthub.v1.customer_profile.customer_profile_entity_assignment": reading(Twilio.Trusthub.CustomerProfileEntityAssignment.self),
        "trusthub_v1 trusthub.v1.customer_profile.customer_profile_evaluation": reading(Twilio.Trusthub.CustomerProfileEvaluation.self),
        "trusthub_v1 trusthub.v1.customer_profile_provisional_copy": reading(Twilio.Trusthub.CustomerProfileProvisionalCopy.self),
        "trusthub_v1 trusthub.v1.end_user": reading(Twilio.Trusthub.EndUser.self),
        "trusthub_v1 trusthub.v1.end_user_type": reading(Twilio.Trusthub.EndUserType.self),
        "trusthub_v1 trusthub.v1.policies": reading(Twilio.Trusthub.Policies.self),
        "trusthub_v1 trusthub.v1.supporting_document": reading(Twilio.Trusthub.SupportingDocument.self),
        "trusthub_v1 trusthub.v1.supporting_document_type": reading(Twilio.Trusthub.SupportingDocumentType.self),
        "trusthub_v1 trusthub.v1.trust_product": reading(Twilio.Trusthub.TrustProduct.self),
        "trusthub_v1 trusthub.v1.trust_product.trust_product_channel_endpoint_assignment": reading(Twilio.Trusthub.TrustProductChannelEndpointAssignment.self),
        "trusthub_v1 trusthub.v1.trust_product.trust_product_entity_assignment": reading(Twilio.Trusthub.TrustProductEntityAssignment.self),
        "trusthub_v1 trusthub.v1.trust_product.trust_product_evaluation": reading(Twilio.Trusthub.TrustProductEvaluation.self),
        "trusthub_v1 trusthub.v1.trust_product_provisional_copy": reading(Twilio.Trusthub.TrustProductProvisionalCopy.self),
    ]
}
