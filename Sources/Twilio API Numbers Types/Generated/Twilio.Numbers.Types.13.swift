import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1CreateEmbeddedSessionResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("sessionId")
        public var sessionId: String
        @Named("sessionToken")
        public var sessionToken: String

        public init(id: String, sessionId: String, sessionToken: String) {
            self.id = id
            self.sessionId = sessionId
            self.sessionToken = sessionToken
        }
    }
}
