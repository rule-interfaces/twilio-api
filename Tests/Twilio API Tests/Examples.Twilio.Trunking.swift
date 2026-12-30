import Twilio_API_Trunking

extension Examples {
    static let trunking: [String: Reading] = [
        "trunking_v1 trunking.v1.trunk.credential_list": reading(Twilio.Trunking.TrunkCredentialList.self),
        "trunking_v1 trunking.v1.trunk.ip_access_control_list": reading(Twilio.Trunking.TrunkIpAccessControlList.self),
        "trunking_v1 trunking.v1.trunk.origination_url": reading(Twilio.Trunking.TrunkOriginationUrl.self),
        "trunking_v1 trunking.v1.trunk.phone_number": reading(Twilio.Trunking.TrunkPhoneNumber.self),
        "trunking_v1 trunking.v1.trunk.recording": reading(Twilio.Trunking.TrunkRecording.self),
        "trunking_v1 trunking.v1.trunk": reading(Twilio.Trunking.Trunk.self),
    ]
}
