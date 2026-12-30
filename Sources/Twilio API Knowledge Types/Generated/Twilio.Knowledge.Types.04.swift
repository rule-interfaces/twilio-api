public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Knowledge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceKnowledge: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var type: String
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var accountSid: String?
        public var knowledgeSourceDetails: JSON?
        public var status: String?
        public var url: String?
        public var embeddingModel: String?

        public init(
            id: String,
            name: String,
            type: String,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            accountSid: String? = nil,
            knowledgeSourceDetails: JSON? = nil,
            status: String? = nil,
            url: String? = nil,
            embeddingModel: String? = nil
        ) {
            self.id = id
            self.name = name
            self.type = type
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.description = description
            self.accountSid = accountSid
            self.knowledgeSourceDetails = knowledgeSourceDetails
            self.status = status
            self.url = url
            self.embeddingModel = embeddingModel
        }
    }
}
