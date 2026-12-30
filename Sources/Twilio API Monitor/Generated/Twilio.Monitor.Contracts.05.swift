public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Monitor_Types

extension TwilioMonitorContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alarms: Alarms.Interface, Sendable {
        public protocol Interface {
            var status: TwilioMonitorContracts.API.V2.Alarms.Status { get }
            func list(_ query: TwilioMonitorContracts.API.V2.Alarms.Request.ListQuery) async throws(Twilio.Monitor.Failure) -> TwilioMonitorContracts.API.V2.Alarms.Reply.List
            func create(_ request: TwilioMonitorContracts.API.V2.Alarms.Request.Create) async throws(Twilio.Monitor.Failure) -> Twilio.Monitor.V2AlarmSidRepsonse
            func get(sid: String) async throws(Twilio.Monitor.Failure) -> Twilio.Monitor.V2AlarmBody
            func update(sid: String, _ request: TwilioMonitorContracts.API.V2.Alarms.Request.Update) async throws(Twilio.Monitor.Failure) -> Twilio.Monitor.V2AlarmSidRepsonse
            func delete(sid: String) async throws(Twilio.Monitor.Failure)
        }
    }
}

extension TwilioMonitorContracts.API.V2.Alarms: HTTP.Interface {}

extension TwilioMonitorContracts.API.V2.Alarms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Alarms"
        HTTP.Query.form(TwilioMonitorContracts.API.V2.Alarms.Request.ListQuery.self)
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Alarms"
        HTTP.Body.json(TwilioMonitorContracts.API.V2.Alarms.Request.Create.self)
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Alarms"
        \.sid
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/Alarms"
        \.sid
        HTTP.Body.json(TwilioMonitorContracts.API.V2.Alarms.Request.Update.self)
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Alarms"
        \.sid
    }
}

extension TwilioMonitorContracts.API.V2.Alarms {
    public enum Request {}
}

extension TwilioMonitorContracts.API.V2.Alarms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?
        @Named("SortOrder")
        public var sortOrder: TwilioMonitorContracts.API.V2.Alarms.Request.ListQuery.SortOrder?

        public init(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil, sortOrder: TwilioMonitorContracts.API.V2.Alarms.Request.ListQuery.SortOrder? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
            self.sortOrder = sortOrder
        }
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("friendlyName")
        public var friendlyName: String
        @Named("queryType")
        public var queryType: TwilioMonitorContracts.API.V2.Alarms.Request.Create.QueryType
        @Named("triggerValue")
        public var triggerValue: Int64
        @Named("timeWindow")
        public var timeWindow: TwilioMonitorContracts.API.V2.Alarms.Request.Create.TimeWindow
        public var description: String
        public var enabled: Bool
        public var query: String?
        public var email: [String]?
        public var webhook: String?
        @Named("consoleIndicator")
        public var consoleIndicator: Bool?

        public init(
            friendlyName: String,
            queryType: TwilioMonitorContracts.API.V2.Alarms.Request.Create.QueryType,
            triggerValue: Int64,
            timeWindow: TwilioMonitorContracts.API.V2.Alarms.Request.Create.TimeWindow,
            description: String,
            enabled: Bool,
            query: String? = nil,
            email: [String]? = nil,
            webhook: String? = nil,
            consoleIndicator: Bool? = nil
        ) {
            self.friendlyName = friendlyName
            self.queryType = queryType
            self.triggerValue = triggerValue
            self.timeWindow = timeWindow
            self.description = description
            self.enabled = enabled
            self.query = query
            self.email = email
            self.webhook = webhook
            self.consoleIndicator = consoleIndicator
        }
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("friendlyName")
        public var friendlyName: String
        @Named("queryType")
        public var queryType: TwilioMonitorContracts.API.V2.Alarms.Request.Update.QueryType
        @Named("triggerValue")
        public var triggerValue: Int64
        @Named("timeWindow")
        public var timeWindow: TwilioMonitorContracts.API.V2.Alarms.Request.Update.TimeWindow
        public var description: String
        public var enabled: Bool
        public var query: String?
        public var email: [String]?
        public var webhook: String?
        @Named("consoleIndicator")
        public var consoleIndicator: Bool?

        public init(
            friendlyName: String,
            queryType: TwilioMonitorContracts.API.V2.Alarms.Request.Update.QueryType,
            triggerValue: Int64,
            timeWindow: TwilioMonitorContracts.API.V2.Alarms.Request.Update.TimeWindow,
            description: String,
            enabled: Bool,
            query: String? = nil,
            email: [String]? = nil,
            webhook: String? = nil,
            consoleIndicator: Bool? = nil
        ) {
            self.friendlyName = friendlyName
            self.queryType = queryType
            self.triggerValue = triggerValue
            self.timeWindow = timeWindow
            self.description = description
            self.enabled = enabled
            self.query = query
            self.email = email
            self.webhook = webhook
            self.consoleIndicator = consoleIndicator
        }
    }
}

extension TwilioMonitorContracts.API.V2.Alarms {
    public enum Reply {}
}

extension TwilioMonitorContracts.API.V2.Alarms.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var alarms: [Twilio.Monitor.V2AlarmBody]?
        public var meta: TwilioMonitorContracts.API.V2.Alarms.Reply.List.Meta?

        public init(alarms: [Twilio.Monitor.V2AlarmBody]? = nil, meta: TwilioMonitorContracts.API.V2.Alarms.Reply.List.Meta? = nil) {
            self.alarms = alarms
            self.meta = meta
        }
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension TwilioMonitorContracts.API.V2.Alarms.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var key: String?
        public var nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var pageSize: Int64?
        public var previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            key: String? = nil,
            nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.firstPageUrl = firstPageUrl
            self.key = key
            self.nextPageUrl = nextPageUrl
            self.page = page
            self.pageSize = pageSize
            self.previousPageUrl = previousPageUrl
            self.url = url
        }
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Request.Create.QueryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ERROR_CODE": .errorCode
            case "LOG_LEVEL": .logLevel
            case "ALL": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .errorCode: "ERROR_CODE"
        case .logLevel: "LOG_LEVEL"
        case .all: "ALL"
        case .other(let value): value
        }
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Request.Create.TimeWindow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIVE_MINS": .fiveMins
            case "FIFTEEN_MINS": .fifteenMins
            case "ONE_HOUR": .oneHour
            case "TWELVE_HOURS": .twelveHours
            case "ONE_DAY": .oneDay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fiveMins: "FIVE_MINS"
        case .fifteenMins: "FIFTEEN_MINS"
        case .oneHour: "ONE_HOUR"
        case .twelveHours: "TWELVE_HOURS"
        case .oneDay: "ONE_DAY"
        case .other(let value): value
        }
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Request.Create {
    public enum QueryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case errorCode
        case logLevel
        case all
        case other(String)
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Request.Create {
    public enum TimeWindow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fiveMins
        case fifteenMins
        case oneHour
        case twelveHours
        case oneDay
        case other(String)
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Request.Update.QueryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ERROR_CODE": .errorCode
            case "LOG_LEVEL": .logLevel
            case "ALL": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .errorCode: "ERROR_CODE"
        case .logLevel: "LOG_LEVEL"
        case .all: "ALL"
        case .other(let value): value
        }
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Request.Update.TimeWindow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIVE_MINS": .fiveMins
            case "FIFTEEN_MINS": .fifteenMins
            case "ONE_HOUR": .oneHour
            case "TWELVE_HOURS": .twelveHours
            case "ONE_DAY": .oneDay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fiveMins: "FIVE_MINS"
        case .fifteenMins: "FIFTEEN_MINS"
        case .oneHour: "ONE_HOUR"
        case .twelveHours: "TWELVE_HOURS"
        case .oneDay: "ONE_DAY"
        case .other(let value): value
        }
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Request.Update {
    public enum QueryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case errorCode
        case logLevel
        case all
        case other(String)
    }
}

extension TwilioMonitorContracts.API.V2.Alarms.Request.Update {
    public enum TimeWindow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fiveMins
        case fifteenMins
        case oneHour
        case twelveHours
        case oneDay
        case other(String)
    }
}
