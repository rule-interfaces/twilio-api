import Twilio_API_OAuth

extension Examples {
    static let oauth: [String: Reading] = [
        "oauth_v1 oauth.v1.token": reading(Twilio.OAuth.V1Token.self),
        "oauth_v2 V2Oauth2TokenResponse": reading(Twilio.OAuth.V2Oauth2TokenResponse.self),
    ]
}
