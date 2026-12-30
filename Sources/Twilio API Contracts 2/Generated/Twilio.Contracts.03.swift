public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio
public import Twilio_API_Types

extension TwilioContracts2.Accounts.Queues {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func get(accountSid: String, queueSid: String, callSid: String) async throws(Twilio.Failure) -> Twilio.QueueMember
            func update(accountSid: String, queueSid: String, callSid: String, _ request: TwilioContracts2.Accounts.Queues.Members.Request.Update) async throws(Twilio.Failure) -> Twilio.QueueMember
            func list(
                accountSid: String,
                queueSid: String,
                _ query: TwilioContracts2.Accounts.Queues.Members.Request.ListQuery
            ) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Queues.Members.Reply.List
        }
    }
}

extension TwilioContracts2.Accounts.Queues.Members: HTTP.Interface {}

extension TwilioContracts2.Accounts.Queues.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Queues"
        \.queueSid
        "Members"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.Queues.Members.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Queues"
        \.queueSid
        "Members"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts2.Accounts.Queues.Members.Request.Update.self)
    }
}

extension TwilioContracts2.Accounts.Queues.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Queues"
        \.queueSid
        "Members.json"
        HTTP.Query.form(TwilioContracts2.Accounts.Queues.Members.Request.ListQuery.self)
    }
}

extension TwilioContracts2.Accounts.Queues.Members {
    public enum Request {}
}

extension TwilioContracts2.Accounts.Queues.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Url")
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("Method")
        public var method: TwilioContracts2.Accounts.Queues.Members.Request.Update.Method?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, method: TwilioContracts2.Accounts.Queues.Members.Request.Update.Method? = nil) {
            self.url = url
            self.method = method
        }
    }
}

extension TwilioContracts2.Accounts.Queues.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts2.Accounts.Queues.Members {
    public enum Reply {}
}

extension TwilioContracts2.Accounts.Queues.Members.Reply {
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
        public var queueMembers: [Twilio.QueueMember]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            queueMembers: [Twilio.QueueMember]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.queueMembers = queueMembers
        }
    }
}

extension TwilioContracts2.Accounts.Queues.Members.Request.Update.Method {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.Queues.Members.Request.Update {
    public enum Method: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
