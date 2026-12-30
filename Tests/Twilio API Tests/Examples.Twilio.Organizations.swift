import Twilio_API_Organizations

extension Examples {
    static let organizations: [String: Reading] = [
        "iam_organizations oauth.v1.token": reading(Twilio.Organizations.Token.self)
    ]
}
