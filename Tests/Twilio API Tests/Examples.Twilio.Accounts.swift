import Twilio_API_Accounts

extension Examples {
    static let accounts: [String: Reading] = [
        "accounts_v1 accounts.v1.auth_token_promotion": reading(Twilio.Accounts.AuthTokenPromotion.self),
        "accounts_v1 accounts.v1.compliance_signals_check": reading(Twilio.Accounts.ComplianceSignalsCheck.self),
        "accounts_v1 accounts.v1.bulk_consents": reading(Twilio.Accounts.BulkConsents.self),
        "accounts_v1 accounts.v1.bulk_contacts": reading(Twilio.Accounts.BulkContacts.self),
        "accounts_v1 accounts.v1.credential.credential_aws": reading(Twilio.Accounts.CredentialAws.self),
        "accounts_v1 accounts.v1.credential.credential_public_key": reading(Twilio.Accounts.CredentialPublicKey.self),
        "accounts_v1 accounts.v1.messaging_geopermissions": reading(Twilio.Accounts.MessagingGeopermissions.self),
        "accounts_v1 accounts.v1.messaging_geopermissions_inheritance": reading(Twilio.Accounts.MessagingGeopermissionsInheritance.self),
        "accounts_v1 accounts.v1.messaging_sms_pumping_protection": reading(Twilio.Accounts.MessagingSmsPumpingProtection.self),
        "accounts_v1 accounts.v1.safelist": reading(Twilio.Accounts.Safelist.self),
        "accounts_v1 accounts.v1.secondary_auth_token": reading(Twilio.Accounts.SecondaryAuthToken.self),
    ]
}
