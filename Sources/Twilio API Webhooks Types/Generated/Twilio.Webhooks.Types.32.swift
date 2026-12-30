import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthProfileRef: Hashable, Sendable, JSON.Coded {
        public let source: Twilio.Webhooks.AuthProfileRef.Source
        @Named("authProfileId")
        public var authProfileId: String

        public init(authProfileId: String) {
            self.authProfileId = authProfileId
            self.source = .reference
        }

        private init(source: Twilio.Webhooks.AuthProfileRef.Source, authProfileId: String) {
            self.source = source
            self.authProfileId = authProfileId
        }
    }
}

extension Twilio.Webhooks.AuthProfileRef.Source {
    public var description: String { rawValue }
}

extension Twilio.Webhooks.AuthProfileRef {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reference = "REFERENCE"
    }
}
