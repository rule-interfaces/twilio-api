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

extension TwilioContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queues: Queues.Interface, Sendable {
        public protocol Interface {
            var members: TwilioContracts2.Accounts.Queues.Members { get }
            func get(accountSid: String, queueSid: String) async throws(Twilio.Failure) -> Twilio.Queue
            func update(accountSid: String, queueSid: String, _ request: TwilioContracts2.Accounts.Queues.Request.Update) async throws(Twilio.Failure) -> Twilio.Queue
            func delete(accountSid: String, queueSid: String) async throws(Twilio.Failure)
            func list(accountSid: String, _ query: TwilioContracts2.Accounts.Queues.Request.ListQuery) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Queues.Reply.List
            func create(accountSid: String, _ request: TwilioContracts2.Accounts.Queues.Request.Create) async throws(Twilio.Failure) -> Twilio.Queue
        }
    }
}

extension TwilioContracts2.Accounts.Queues: HTTP.Interface {}

extension TwilioContracts2.Accounts.Queues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Queues.json"
        HTTP.Query.form(TwilioContracts2.Accounts.Queues.Request.ListQuery.self)
    }
}

extension TwilioContracts2.Accounts.Queues.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Queues.json"
        HTTP.Body.form(TwilioContracts2.Accounts.Queues.Request.Create.self)
    }
}

extension TwilioContracts2.Accounts.Queues.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Queues"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.Queues.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Queues"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts2.Accounts.Queues.Request.Update.self)
    }
}

extension TwilioContracts2.Accounts.Queues.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "Queues"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.Queues {
    public enum Request {}
}

extension TwilioContracts2.Accounts.Queues.Request {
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

extension TwilioContracts2.Accounts.Queues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("MaxSize")
        public var maxSize: Int64?

        public init(friendlyName: String, maxSize: Int64? = nil) {
            self.friendlyName = friendlyName
            self.maxSize = maxSize
        }
    }
}

extension TwilioContracts2.Accounts.Queues.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("MaxSize")
        public var maxSize: Int64?

        public init(friendlyName: String? = nil, maxSize: Int64? = nil) {
            self.friendlyName = friendlyName
            self.maxSize = maxSize
        }
    }
}

extension TwilioContracts2.Accounts.Queues {
    public enum Reply {}
}

extension TwilioContracts2.Accounts.Queues.Reply {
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
        public var queues: [Twilio.Queue]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            queues: [Twilio.Queue]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.queues = queues
        }
    }
}
