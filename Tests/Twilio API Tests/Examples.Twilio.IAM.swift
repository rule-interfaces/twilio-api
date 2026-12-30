import Twilio_API_IAM

extension Examples {
    static let iam: [String: Reading] = [
        "iam_v1 iam.v1.get_keys": reading(Twilio.IAM.GetKeys.self),
        "iam_v1 iam.v1.new_key": reading(Twilio.IAM.NewKey.self),
        "iam_v1 iam.v1.key": reading(Twilio.IAM.Key.self),
        "iam_v1 iam.v1.role_permission": reading(Twilio.IAM.RolePermission.self),
        "iam_v1 oauth.v1.token": reading(Twilio.IAM.Token.self),
    ]
}
