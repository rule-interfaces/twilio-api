public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionDetails: Hashable, Sendable, JSON.Coded {
        public var trigger: Twilio.Intelligence.ExecutionDetails.Trigger
        public var communications: Twilio.Intelligence.ExecutionDetails.Communications
        public var channels: [String]
        public var participants: [Twilio.Intelligence.ExecutionDetails.Participants]
        @Named("resolvedContext")
        public var resolvedContext: Twilio.Intelligence.ResolvedContext?

        public init(
            trigger: Twilio.Intelligence.ExecutionDetails.Trigger,
            communications: Twilio.Intelligence.ExecutionDetails.Communications,
            channels: [String],
            participants: [Twilio.Intelligence.ExecutionDetails.Participants],
            resolvedContext: Twilio.Intelligence.ResolvedContext? = nil
        ) {
            self.trigger = trigger
            self.communications = communications
            self.channels = channels
            self.participants = participants
            self.resolvedContext = resolvedContext
        }
    }
}

extension Twilio.Intelligence.ExecutionDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trigger: Hashable, Sendable, JSON.Coded {
        public var on: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(on: String, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.on = on
            self.timestamp = timestamp
        }
    }
}

extension Twilio.Intelligence.ExecutionDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Communications: Hashable, Sendable, JSON.Coded {
        public var first: String
        public var last: String

        public init(first: String, last: String) {
            self.first = first
            self.last = last
        }
    }
}

extension Twilio.Intelligence.ExecutionDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Participants: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("profileId")
        public var profileId: String?
        public var type: String?

        public init(id: String, profileId: String? = nil, type: String? = nil) {
            self.id = id
            self.profileId = profileId
            self.type = type
        }
    }
}
