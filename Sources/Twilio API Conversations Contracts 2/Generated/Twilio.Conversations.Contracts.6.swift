public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Twilio_API_Conversations_Types

extension TwilioConversationsContracts2.V2.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Communications: Communications.Interface, Sendable {
        public protocol Interface {
            func list(
                conversationId: String,
                _ query: TwilioConversationsContracts2.V2.Conversations.Communications.Request.ListQuery
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List
            func create(
                conversationId: String,
                _ request: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Create
            func get(conversationId: String, id: String) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Get
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications: HTTP.Interface {}

extension TwilioConversationsContracts2.V2.Conversations.Communications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Conversations"
        \.conversationId
        "Communications"
        HTTP.Query.form(TwilioConversationsContracts2.V2.Conversations.Communications.Request.ListQuery.self)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Conversations"
        \.conversationId
        "Communications"
        HTTP.Body.json(TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.self)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Conversations"
        \.conversationId
        "Communications"
        \.id
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications {
    public enum Request {}
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("channelId")
        public var channelId: String?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(channelId: String? = nil, pageSize: Int64? = nil, pageToken: String? = nil) {
            self.channelId = channelId
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var author: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Author
        public var content: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content
        public var recipients: [TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Recipients]
        @Named("channelId")
        public var channelId: String?
        @Named("resourceId")
        public var resourceId: String?
        @Named("occurredAt")
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            author: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Author,
            content: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content,
            recipients: [TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Recipients],
            channelId: String? = nil,
            resourceId: String? = nil,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.author = author
            self.content = content
            self.recipients = recipients
            self.channelId = channelId
            self.resourceId = resourceId
            self.occurredAt = occurredAt
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications {
    public enum Reply {}
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var communications: [TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Communications]
        public var meta: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Meta

        public init(
            communications: [TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Communications],
            meta: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Meta
        ) {
            self.communications = communications
            self.meta = meta
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("conversationId")
        public var conversationId: String
        @Named("accountId")
        public var accountId: String
        public var author: Twilio.Conversations.V2ParticipantAddress
        public var content: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Create.Content
        public var recipients: [TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Create.Recipients]
        @Named("channelId")
        public var channelId: String?
        @Named("resourceId")
        public var resourceId: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("occurredAt")
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            conversationId: String,
            accountId: String,
            author: Twilio.Conversations.V2ParticipantAddress,
            content: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Create.Content,
            recipients: [TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Create.Recipients],
            channelId: String? = nil,
            resourceId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.conversationId = conversationId
            self.accountId = accountId
            self.author = author
            self.content = content
            self.recipients = recipients
            self.channelId = channelId
            self.resourceId = resourceId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.occurredAt = occurredAt
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("conversationId")
        public var conversationId: String
        @Named("accountId")
        public var accountId: String
        public var author: Twilio.Conversations.V2ParticipantAddress
        public var content: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Get.Content
        public var recipients: [TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Get.Recipients]
        @Named("channelId")
        public var channelId: String?
        @Named("resourceId")
        public var resourceId: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("occurredAt")
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            conversationId: String,
            accountId: String,
            author: Twilio.Conversations.V2ParticipantAddress,
            content: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Get.Content,
            recipients: [TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Get.Recipients],
            channelId: String? = nil,
            resourceId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.conversationId = conversationId
            self.accountId = accountId
            self.author = author
            self.content = content
            self.recipients = recipients
            self.channelId = channelId
            self.resourceId = resourceId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.occurredAt = occurredAt
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Communications.Content {
    public static var coder: Twilio.Conversations.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("TEXT") { return .v2ContentText(try Twilio.Conversations.V2ContentText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("TRANSCRIPTION") { return .v2ContentTranscription(try Twilio.Conversations.V2ContentTranscription.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .v2ContentText(let value): try Twilio.Conversations.V2ContentText.coder.json(value)
                case .v2ContentTranscription(let value): try Twilio.Conversations.V2ContentTranscription.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Communications.Recipients.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VOICE": .voice
            case "SMS": .sms
            case "RCS": .rcs
            case "EMAIL": .email
            case "WHATSAPP": .whatsapp
            case "CHAT": .chat
            case "VIDEO": .video
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voice: "VOICE"
        case .sms: "SMS"
        case .rcs: "RCS"
        case .email: "EMAIL"
        case .whatsapp: "WHATSAPP"
        case .chat: "CHAT"
        case .video: "VIDEO"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Communications.Recipients.DeliveryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INITIATED": .initiated
            case "IN_PROGRESS": .inProgress
            case "DELIVERED": .delivered
            case "READ": .read
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initiated: "INITIATED"
        case .inProgress: "IN_PROGRESS"
        case .delivered: "DELIVERED"
        case .read: "READ"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Communications.Recipients {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case sms
        case rcs
        case email
        case whatsapp
        case chat
        case video
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Communications.Recipients {
    public enum DeliveryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initiated
        case inProgress
        case delivered
        case read
        case completed
        case failed
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Communications {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case v2ContentText(Twilio.Conversations.V2ContentText)
        indirect case v2ContentTranscription(Twilio.Conversations.V2ContentTranscription)
        case other(JSON)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Communications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipients: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var channel: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Communications.Recipients.Channel
        @Named("participantId")
        public var participantId: String?
        @Named("deliveryStatus")
        public var deliveryStatus: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Communications.Recipients.DeliveryStatus?

        public init(
            address: String,
            channel: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Communications.Recipients.Channel,
            participantId: String? = nil,
            deliveryStatus: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Communications.Recipients.DeliveryStatus? = nil
        ) {
            self.address = address
            self.channel = channel
            self.participantId = participantId
            self.deliveryStatus = deliveryStatus
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Communications: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("conversationId")
        public var conversationId: String
        @Named("accountId")
        public var accountId: String
        public var author: Twilio.Conversations.V2ParticipantAddress
        public var content: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Communications.Content
        public var recipients: [TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Communications.Recipients]
        @Named("channelId")
        public var channelId: String?
        @Named("resourceId")
        public var resourceId: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("occurredAt")
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            conversationId: String,
            accountId: String,
            author: Twilio.Conversations.V2ParticipantAddress,
            content: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Communications.Content,
            recipients: [TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List.Communications.Recipients],
            channelId: String? = nil,
            resourceId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.conversationId = conversationId
            self.accountId = accountId
            self.author = author
            self.content = content
            self.recipients = recipients
            self.channelId = channelId
            self.resourceId = resourceId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.occurredAt = occurredAt
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var key: String?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("previousToken")
        public var previousToken: String?
        @Named("nextToken")
        public var nextToken: String?

        public init(key: String? = nil, pageSize: Int64? = nil, previousToken: String? = nil, nextToken: String? = nil) {
            self.key = key
            self.pageSize = pageSize
            self.previousToken = previousToken
            self.nextToken = nextToken
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Author.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VOICE": .voice
            case "SMS": .sms
            case "RCS": .rcs
            case "EMAIL": .email
            case "WHATSAPP": .whatsapp
            case "CHAT": .chat
            case "VIDEO": .video
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voice: "VOICE"
        case .sms: "SMS"
        case .rcs: "RCS"
        case .email: "EMAIL"
        case .whatsapp: "WHATSAPP"
        case .chat: "CHAT"
        case .video: "VIDEO"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Author {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case sms
        case rcs
        case email
        case whatsapp
        case chat
        case video
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentText.TypeValue {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text = "TEXT"
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentTranscription.TypeValue {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentTranscription {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transcription = "TRANSCRIPTION"
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentTranscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transcription: Hashable, Sendable, JSON.Coded {
        public var channel: Int64?
        public var confidence: Double?
        public var engine: String?

        public init(channel: Int64? = nil, confidence: Double? = nil, engine: String? = nil) {
            self.channel = channel
            self.confidence = confidence
            self.engine = engine
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content {
    public static var coder: Twilio.Conversations.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("TEXT") {
                    return .contentText(try TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentText.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("TRANSCRIPTION") {
                    return .contentTranscription(try TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentTranscription.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .contentText(let value): try TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentText.coder.json(value)
                case .contentTranscription(let value): try TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentTranscription.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentText: Hashable, Sendable, JSON.Coded {
        public let type: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentText.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(type: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentText.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentTranscription: Hashable, Sendable, JSON.Coded {
        public let type: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentTranscription.TypeValue
        public var text: String
        public var transcription: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentTranscription.Transcription?

        public init(text: String, transcription: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentTranscription.Transcription? = nil) {
            self.text = text
            self.transcription = transcription
            self.type = .transcription
        }

        private init(
            type: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentTranscription.TypeValue,
            text: String,
            transcription: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentTranscription.Transcription?
        ) {
            self.type = type
            self.text = text
            self.transcription = transcription
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Recipients.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VOICE": .voice
            case "SMS": .sms
            case "RCS": .rcs
            case "EMAIL": .email
            case "WHATSAPP": .whatsapp
            case "CHAT": .chat
            case "VIDEO": .video
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voice: "VOICE"
        case .sms: "SMS"
        case .rcs: "RCS"
        case .email: "EMAIL"
        case .whatsapp: "WHATSAPP"
        case .chat: "CHAT"
        case .video: "VIDEO"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Recipients {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case sms
        case rcs
        case email
        case whatsapp
        case chat
        case video
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Author: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var channel: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Author.Channel
        @Named("participantId")
        public var participantId: String?

        public init(address: String, channel: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Author.Channel, participantId: String? = nil) {
            self.address = address
            self.channel = channel
            self.participantId = participantId
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case contentText(TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentText)
        indirect case contentTranscription(TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content.ContentTranscription)
        case other(JSON)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipients: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var channel: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Recipients.Channel
        @Named("participantId")
        public var participantId: String?

        public init(address: String, channel: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Recipients.Channel, participantId: String? = nil) {
            self.address = address
            self.channel = channel
            self.participantId = participantId
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Create.Content {
    public static var coder: Twilio.Conversations.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("TEXT") { return .v2ContentText(try Twilio.Conversations.V2ContentText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("TRANSCRIPTION") { return .v2ContentTranscription(try Twilio.Conversations.V2ContentTranscription.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .v2ContentText(let value): try Twilio.Conversations.V2ContentText.coder.json(value)
                case .v2ContentTranscription(let value): try Twilio.Conversations.V2ContentTranscription.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Create.Recipients.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VOICE": .voice
            case "SMS": .sms
            case "RCS": .rcs
            case "EMAIL": .email
            case "WHATSAPP": .whatsapp
            case "CHAT": .chat
            case "VIDEO": .video
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voice: "VOICE"
        case .sms: "SMS"
        case .rcs: "RCS"
        case .email: "EMAIL"
        case .whatsapp: "WHATSAPP"
        case .chat: "CHAT"
        case .video: "VIDEO"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Create.Recipients.DeliveryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INITIATED": .initiated
            case "IN_PROGRESS": .inProgress
            case "DELIVERED": .delivered
            case "READ": .read
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initiated: "INITIATED"
        case .inProgress: "IN_PROGRESS"
        case .delivered: "DELIVERED"
        case .read: "READ"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Create.Recipients {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case sms
        case rcs
        case email
        case whatsapp
        case chat
        case video
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Create.Recipients {
    public enum DeliveryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initiated
        case inProgress
        case delivered
        case read
        case completed
        case failed
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Create {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case v2ContentText(Twilio.Conversations.V2ContentText)
        indirect case v2ContentTranscription(Twilio.Conversations.V2ContentTranscription)
        case other(JSON)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipients: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var channel: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Create.Recipients.Channel
        @Named("participantId")
        public var participantId: String?
        @Named("deliveryStatus")
        public var deliveryStatus: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Create.Recipients.DeliveryStatus?

        public init(
            address: String,
            channel: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Create.Recipients.Channel,
            participantId: String? = nil,
            deliveryStatus: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Create.Recipients.DeliveryStatus? = nil
        ) {
            self.address = address
            self.channel = channel
            self.participantId = participantId
            self.deliveryStatus = deliveryStatus
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Get.Content {
    public static var coder: Twilio.Conversations.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("TEXT") { return .v2ContentText(try Twilio.Conversations.V2ContentText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("TRANSCRIPTION") { return .v2ContentTranscription(try Twilio.Conversations.V2ContentTranscription.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .v2ContentText(let value): try Twilio.Conversations.V2ContentText.coder.json(value)
                case .v2ContentTranscription(let value): try Twilio.Conversations.V2ContentTranscription.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Get.Recipients.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VOICE": .voice
            case "SMS": .sms
            case "RCS": .rcs
            case "EMAIL": .email
            case "WHATSAPP": .whatsapp
            case "CHAT": .chat
            case "VIDEO": .video
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voice: "VOICE"
        case .sms: "SMS"
        case .rcs: "RCS"
        case .email: "EMAIL"
        case .whatsapp: "WHATSAPP"
        case .chat: "CHAT"
        case .video: "VIDEO"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Get.Recipients.DeliveryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INITIATED": .initiated
            case "IN_PROGRESS": .inProgress
            case "DELIVERED": .delivered
            case "READ": .read
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initiated: "INITIATED"
        case .inProgress: "IN_PROGRESS"
        case .delivered: "DELIVERED"
        case .read: "READ"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Get.Recipients {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case sms
        case rcs
        case email
        case whatsapp
        case chat
        case video
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Get.Recipients {
    public enum DeliveryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initiated
        case inProgress
        case delivered
        case read
        case completed
        case failed
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Get {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case v2ContentText(Twilio.Conversations.V2ContentText)
        indirect case v2ContentTranscription(Twilio.Conversations.V2ContentTranscription)
        case other(JSON)
    }
}

extension TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipients: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var channel: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Get.Recipients.Channel
        @Named("participantId")
        public var participantId: String?
        @Named("deliveryStatus")
        public var deliveryStatus: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Get.Recipients.DeliveryStatus?

        public init(
            address: String,
            channel: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Get.Recipients.Channel,
            participantId: String? = nil,
            deliveryStatus: TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Get.Recipients.DeliveryStatus? = nil
        ) {
            self.address = address
            self.channel = channel
            self.participantId = participantId
            self.deliveryStatus = deliveryStatus
        }
    }
}
