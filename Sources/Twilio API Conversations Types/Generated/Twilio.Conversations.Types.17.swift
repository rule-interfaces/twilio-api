public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceConversationMessageReceipt: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var chatServiceSid: String?
        public var conversationSid: String?
        public var messageSid: String?
        public var sid: String?
        public var channelMessageSid: String?
        public var participantSid: String?
        public var status: Twilio.Conversations.V1ServiceConversationMessageReceipt.Status?
        public var errorCode: Int64?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            chatServiceSid: String? = nil,
            conversationSid: String? = nil,
            messageSid: String? = nil,
            sid: String? = nil,
            channelMessageSid: String? = nil,
            participantSid: String? = nil,
            status: Twilio.Conversations.V1ServiceConversationMessageReceipt.Status? = nil,
            errorCode: Int64? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.chatServiceSid = chatServiceSid
            self.conversationSid = conversationSid
            self.messageSid = messageSid
            self.sid = sid
            self.channelMessageSid = channelMessageSid
            self.participantSid = participantSid
            self.status = status
            self.errorCode = errorCode
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}

extension Twilio.Conversations.V1ServiceConversationMessageReceipt.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "read": .read
            case "failed": .failed
            case "delivered": .delivered
            case "undelivered": .undelivered
            case "sent": .sent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .read: "read"
        case .failed: "failed"
        case .delivered: "delivered"
        case .undelivered: "undelivered"
        case .sent: "sent"
        case .other(let value): value
        }
    }
}

extension Twilio.Conversations.V1ServiceConversationMessageReceipt {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case failed
        case delivered
        case undelivered
        case sent
        case other(String)
    }
}
