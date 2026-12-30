import Twilio_API_Voice

extension Examples {
    static let voice: [String: Reading] = [
        "voice_v1 voice.v1.byoc_trunk": reading(Twilio.Voice.ByocTrunk.self),
        "voice_v1 voice.v1.connection_policy": reading(Twilio.Voice.ConnectionPolicy.self),
        "voice_v1 voice.v1.connection_policy.connection_policy_target": reading(Twilio.Voice.ConnectionPolicyTarget.self),
        "voice_v1 voice.v1.dialing_permissions.dialing_permissions_country-instance": reading(Twilio.Voice.DialingPermissionsCountryInstance.self),
        "voice_v1 voice.v1.dialing_permissions.dialing_permissions_country": reading(Twilio.Voice.DialingPermissionsCountry.self),
        "voice_v1 voice.v1.dialing_permissions.dialing_permissions_country_bulk_update": reading(Twilio.Voice.DialingPermissionsCountryBulkUpdate.self),
        "voice_v1 voice.v1.dialing_permissions.dialing_permissions_country.dialing_permissions_hrs_prefixes": reading(Twilio.Voice.DialingPermissionsCountryDialingPermissionsHrsPrefixes.self),
        "voice_v1 voice.v1.dialing_permissions.dialing_permissions_settings": reading(Twilio.Voice.DialingPermissionsSettings.self),
        "voice_v1 voice.v1.ip_record": reading(Twilio.Voice.IpRecord.self),
        "voice_v1 voice.v1.source_ip_mapping": reading(Twilio.Voice.SourceIpMapping.self),
    ]
}
