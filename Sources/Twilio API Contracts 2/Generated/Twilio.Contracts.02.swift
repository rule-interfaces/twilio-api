public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio
public import Twilio_API_Types

extension TwilioContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var media: TwilioContracts2.Accounts.Messages.Media { get }
            func get(accountSid: String, messageSid: String) async throws(Twilio.Failure) -> Twilio.Message
            func update(accountSid: String, messageSid: String, _ request: TwilioContracts2.Accounts.Messages.Request.Update) async throws(Twilio.Failure) -> Twilio.Message
            func delete(accountSid: String, messageSid: String) async throws(Twilio.Failure)
            func list(accountSid: String, _ query: TwilioContracts2.Accounts.Messages.Request.ListQuery) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Messages.Reply.List
            func create(accountSid: String, _ request: TwilioContracts2.Accounts.Messages.Request.Create) async throws(Twilio.Failure) -> Twilio.Message
            func feedback(accountSid: String, messageSid: String, _ request: TwilioContracts2.Accounts.Messages.Request.Feedback) async throws(Twilio.Failure) -> Twilio.MessageFeedback
        }
    }
}

extension TwilioContracts2.Accounts.Messages: HTTP.Interface {}

extension TwilioContracts2.Accounts.Messages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Messages.json"
        HTTP.Query.form(TwilioContracts2.Accounts.Messages.Request.ListQuery.self)
    }
}

extension TwilioContracts2.Accounts.Messages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Messages.json"
        HTTP.Body.form(TwilioContracts2.Accounts.Messages.Request.Create.self)
    }
}

extension TwilioContracts2.Accounts.Messages.Feedback: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Messages"
        \.messageSid
        "Feedback.json"
        HTTP.Body.form(TwilioContracts2.Accounts.Messages.Request.Feedback.self)
    }
}

extension TwilioContracts2.Accounts.Messages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Messages"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.Messages.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Messages"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts2.Accounts.Messages.Request.Update.self)
    }
}

extension TwilioContracts2.Accounts.Messages.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "Messages"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.Messages {
    public enum Request {}
}

extension TwilioContracts2.Accounts.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("To")
        public var to: String?
        @Named("From")
        public var from: String?
        @Named("DateSent")
        public var dateSent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateSent<")
        public var dateSent2: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateSent>")
        public var dateSent3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            to: String? = nil,
            from: String? = nil,
            dateSent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateSent2: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateSent3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.to = to
            self.from = from
            self.dateSent = dateSent
            self.dateSent2 = dateSent2
            self.dateSent3 = dateSent3
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts2.Accounts.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("To")
        public var to: String
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("ApplicationSid")
        public var applicationSid: String?
        @Named("MaxPrice")
        public var maxPrice: Double?
        @Named("ProvideFeedback")
        public var provideFeedback: Bool?
        @Named("Attempt")
        public var attempt: Int64?
        @Named("ValidityPeriod")
        public var validityPeriod: Int64?
        @Named("ForceDelivery")
        public var forceDelivery: Bool?
        @Named("ContentRetention")
        public var contentRetention: TwilioContracts2.Accounts.Messages.Request.Create.ContentRetention?
        @Named("AddressRetention")
        public var addressRetention: TwilioContracts2.Accounts.Messages.Request.Create.AddressRetention?
        @Named("SmartEncoded")
        public var smartEncoded: Bool?
        @Named("PersistentAction")
        public var persistentAction: [String]?
        @Named("TrafficType")
        public var trafficType: String?
        @Named("ShortenUrls")
        public var shortenUrls: Bool?
        @Named("ScheduleType")
        public var scheduleType: String?
        @Named("SendAt")
        public var sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("SendAsMms")
        public var sendAsMms: Bool?
        @Named("ContentVariables")
        public var contentVariables: String?
        @Named("MessageIntent")
        public var messageIntent: String?
        @Named("RiskCheck")
        public var riskCheck: TwilioContracts2.Accounts.Messages.Request.Create.RiskCheck?
        @Named("From")
        public var from: String?
        @Named("FallbackFrom")
        public var fallbackFrom: String?
        @Named("MessagingServiceSid")
        public var messagingServiceSid: String?
        @Named("Body")
        public var body: String?
        @Named("MediaUrl")
        public var mediaUrl: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        @Named("ContentSid")
        public var contentSid: String?

        public init(
            to: String,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            applicationSid: String? = nil,
            maxPrice: Double? = nil,
            provideFeedback: Bool? = nil,
            attempt: Int64? = nil,
            validityPeriod: Int64? = nil,
            forceDelivery: Bool? = nil,
            contentRetention: TwilioContracts2.Accounts.Messages.Request.Create.ContentRetention? = nil,
            addressRetention: TwilioContracts2.Accounts.Messages.Request.Create.AddressRetention? = nil,
            smartEncoded: Bool? = nil,
            persistentAction: [String]? = nil,
            trafficType: String? = nil,
            shortenUrls: Bool? = nil,
            scheduleType: String? = nil,
            sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sendAsMms: Bool? = nil,
            contentVariables: String? = nil,
            messageIntent: String? = nil,
            riskCheck: TwilioContracts2.Accounts.Messages.Request.Create.RiskCheck? = nil,
            from: String? = nil,
            fallbackFrom: String? = nil,
            messagingServiceSid: String? = nil,
            body: String? = nil,
            mediaUrl: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            contentSid: String? = nil
        ) {
            self.to = to
            self.statusCallback = statusCallback
            self.applicationSid = applicationSid
            self.maxPrice = maxPrice
            self.provideFeedback = provideFeedback
            self.attempt = attempt
            self.validityPeriod = validityPeriod
            self.forceDelivery = forceDelivery
            self.contentRetention = contentRetention
            self.addressRetention = addressRetention
            self.smartEncoded = smartEncoded
            self.persistentAction = persistentAction
            self.trafficType = trafficType
            self.shortenUrls = shortenUrls
            self.scheduleType = scheduleType
            self.sendAt = sendAt
            self.sendAsMms = sendAsMms
            self.contentVariables = contentVariables
            self.messageIntent = messageIntent
            self.riskCheck = riskCheck
            self.from = from
            self.fallbackFrom = fallbackFrom
            self.messagingServiceSid = messagingServiceSid
            self.body = body
            self.mediaUrl = mediaUrl
            self.contentSid = contentSid
        }
    }
}

extension TwilioContracts2.Accounts.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Feedback: Hashable, Sendable, Form.Coded {
        @Named("Outcome")
        public var outcome: TwilioContracts2.Accounts.Messages.Request.Feedback.Outcome?

        public init(outcome: TwilioContracts2.Accounts.Messages.Request.Feedback.Outcome? = nil) {
            self.outcome = outcome
        }
    }
}

extension TwilioContracts2.Accounts.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Body")
        public var body: String?
        @Named("Status")
        public var status: String?

        public init(body: String? = nil, status: String? = nil) {
            self.body = body
            self.status = status
        }
    }
}

extension TwilioContracts2.Accounts.Messages {
    public enum Reply {}
}

extension TwilioContracts2.Accounts.Messages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var end: Int64?
        public var firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var pageSize: Int64?
        public var previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var start: Int64?
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var messages: [Twilio.Message]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            messages: [Twilio.Message]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.messages = messages
        }
    }
}

extension TwilioContracts2.Accounts.Messages.Request.Create.ContentRetention {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.Messages.Request.Create.AddressRetention {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.Messages.Request.Create.RiskCheck {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.Messages.Request.Create {
    public enum ContentRetention: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case retain
        case discard
    }
}

extension TwilioContracts2.Accounts.Messages.Request.Create {
    public enum AddressRetention: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case retain
        case obfuscate
    }
}

extension TwilioContracts2.Accounts.Messages.Request.Create {
    public enum RiskCheck: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enable
        case disable
    }
}

extension TwilioContracts2.Accounts.Messages.Request.Feedback.Outcome {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.Messages.Request.Feedback {
    public enum Outcome: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case confirmed
        case unconfirmed
    }
}
