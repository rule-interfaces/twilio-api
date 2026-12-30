public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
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

extension TwilioContracts2.Accounts.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Records: Records.Interface, Sendable {
        public protocol Interface {
            var allTime: TwilioContracts2.Accounts.Usage.Records.AllTime { get }
            var daily: TwilioContracts2.Accounts.Usage.Records.Daily { get }
            var lastMonth: TwilioContracts2.Accounts.Usage.Records.LastMonth { get }
            var monthly: TwilioContracts2.Accounts.Usage.Records.Monthly { get }
            var thisMonth: TwilioContracts2.Accounts.Usage.Records.ThisMonth { get }
            var today: TwilioContracts2.Accounts.Usage.Records.Today { get }
            var yearly: TwilioContracts2.Accounts.Usage.Records.Yearly { get }
            var yesterday: TwilioContracts2.Accounts.Usage.Records.Yesterday { get }
            func list(accountSid: String, _ query: TwilioContracts2.Accounts.Usage.Records.Request.ListQuery) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Usage.Records.Reply.List
        }
    }
}

extension TwilioContracts2.Accounts.Usage.Records: HTTP.Interface {}

extension TwilioContracts2.Accounts.Usage.Records.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Usage/Records.json"
        HTTP.Query.form(TwilioContracts2.Accounts.Usage.Records.Request.ListQuery.self)
    }
}

extension TwilioContracts2.Accounts.Usage.Records {
    public enum Request {}
}

extension TwilioContracts2.Accounts.Usage.Records.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Category")
        public var category: String?
        @Named("StartDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("EndDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("IncludeSubaccounts")
        public var includeSubaccounts: Bool?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            category: String? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            includeSubaccounts: Bool? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.category = category
            self.startDate = startDate
            self.endDate = endDate
            self.includeSubaccounts = includeSubaccounts
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts2.Accounts.Usage.Records {
    public enum Reply {}
}

extension TwilioContracts2.Accounts.Usage.Records.Reply {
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
        public var usageRecords: [Twilio.UsageRecord]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            usageRecords: [Twilio.UsageRecord]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.usageRecords = usageRecords
        }
    }
}
