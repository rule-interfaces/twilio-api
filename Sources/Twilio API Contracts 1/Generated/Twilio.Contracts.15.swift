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

extension TwilioContracts1.Accounts.Calls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notifications: Notifications.Interface, Sendable {
        public protocol Interface {
            func get(accountSid: String, callSid: String, sid: String) async throws(Twilio.Failure) -> Twilio.CallNotificationInstance
            func list(
                accountSid: String,
                callSid: String,
                _ query: TwilioContracts1.Accounts.Calls.Notifications.Request.ListQuery
            ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Calls.Notifications.Reply.List
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Notifications: HTTP.Interface {}

extension TwilioContracts1.Accounts.Calls.Notifications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        \.callSid
        "Notifications"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.Calls.Notifications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        \.callSid
        "Notifications.json"
        HTTP.Query.form(TwilioContracts1.Accounts.Calls.Notifications.Request.ListQuery.self)
    }
}

extension TwilioContracts1.Accounts.Calls.Notifications {
    public enum Request {}
}

extension TwilioContracts1.Accounts.Calls.Notifications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Log")
        public var log: Int64?
        @Named("MessageDate")
        public var messageDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("MessageDate<")
        public var messageDate2: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("MessageDate>")
        public var messageDate3: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            log: Int64? = nil,
            messageDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            messageDate2: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            messageDate3: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.log = log
            self.messageDate = messageDate
            self.messageDate2 = messageDate2
            self.messageDate3 = messageDate3
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Notifications {
    public enum Reply {}
}

extension TwilioContracts1.Accounts.Calls.Notifications.Reply {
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
        public var notifications: [Twilio.CallNotification]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            notifications: [Twilio.CallNotification]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.notifications = notifications
        }
    }
}
