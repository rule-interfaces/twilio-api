public import Twilio

extension Twilio {
    @frozen public struct Credentials: Hashable, Sendable {
        public let user: String
        public let password: String

        private init(user: String, password: String) {
            self.user = user
            self.password = password
        }
    }
}

extension Twilio.Credentials {
    public static func account(_ sid: String, token: String) -> Self { Self(user: sid, password: token) }

    public static func key(_ sid: String, secret: String) -> Self { Self(user: sid, password: secret) }
}

extension Twilio.Credentials: CustomReflectable {
    public var customMirror: Mirror { Mirror(self, children: ["user": user, "password": "hidden"]) }
}
