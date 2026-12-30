public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Communication: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("participantId")
        public var participantId: String
        public var content: Twilio.Intelligence.Content
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(id: String, participantId: String, content: Twilio.Intelligence.Content, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.id = id
            self.participantId = participantId
            self.content = content
            self.createdAt = createdAt
        }
    }
}
