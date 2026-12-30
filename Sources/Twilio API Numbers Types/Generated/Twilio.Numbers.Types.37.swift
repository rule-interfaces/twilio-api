import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1EmbeddedSession: Hashable, Sendable, JSON.Coded {
        @Named("sessionId")
        public var sessionId: String
        @Named("sessionToken")
        public var sessionToken: String

        public init(sessionId: String, sessionToken: String) {
            self.sessionId = sessionId
            self.sessionToken = sessionToken
        }
    }
}
