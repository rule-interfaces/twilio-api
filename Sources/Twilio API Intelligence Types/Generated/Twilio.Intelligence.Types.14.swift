public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelligenceConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public var id: String
        @Named("displayName")
        public var displayName: String
        public var version: Int64
        public var rules: [Twilio.Intelligence.Rule]
        @Named("dateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("dateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            accountId: String,
            id: String,
            displayName: String,
            version: Int64,
            rules: [Twilio.Intelligence.Rule],
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.accountId = accountId
            self.id = id
            self.displayName = displayName
            self.version = version
            self.rules = rules
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.description = description
        }
    }
}
