public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceConversationMessage: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var chatServiceSid: String?
        public var conversationSid: String?
        public var sid: String?
        public var index: Int64?
        public var author: String?
        public var body: String?
        public var media: [JSON]?
        public var attributes: String?
        public var participantSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var delivery: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?
        public var contentSid: String?

        public init(
            accountSid: String? = nil,
            chatServiceSid: String? = nil,
            conversationSid: String? = nil,
            sid: String? = nil,
            index: Int64? = nil,
            author: String? = nil,
            body: String? = nil,
            media: [JSON]? = nil,
            attributes: String? = nil,
            participantSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            delivery: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil,
            contentSid: String? = nil
        ) {
            self.accountSid = accountSid
            self.chatServiceSid = chatServiceSid
            self.conversationSid = conversationSid
            self.sid = sid
            self.index = index
            self.author = author
            self.body = body
            self.media = media
            self.attributes = attributes
            self.participantSid = participantSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.delivery = delivery
            self.url = url
            self.links = links
            self.contentSid = contentSid
        }
    }
}
