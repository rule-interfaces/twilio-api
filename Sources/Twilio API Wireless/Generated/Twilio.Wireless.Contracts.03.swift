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
public import Twilio_API_Wireless_Types

extension TwilioWirelessContracts.API.V1.Sims {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataSessions: DataSessions.Interface, Sendable {
        public protocol Interface {
            func list(
                simSid: String,
                _ query: TwilioWirelessContracts.API.V1.Sims.DataSessions.Request.ListQuery
            ) async throws(Twilio.Wireless.Failure) -> TwilioWirelessContracts.API.V1.Sims.DataSessions.Reply.List
        }
    }
}

extension TwilioWirelessContracts.API.V1.Sims.DataSessions: HTTP.Interface {}

extension TwilioWirelessContracts.API.V1.Sims.DataSessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Sims"
        \.simSid
        "DataSessions"
        HTTP.Query.form(TwilioWirelessContracts.API.V1.Sims.DataSessions.Request.ListQuery.self)
    }
}

extension TwilioWirelessContracts.API.V1.Sims.DataSessions {
    public enum Request {}
}

extension TwilioWirelessContracts.API.V1.Sims.DataSessions.Request {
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

extension TwilioWirelessContracts.API.V1.Sims.DataSessions {
    public enum Reply {}
}

extension TwilioWirelessContracts.API.V1.Sims.DataSessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var dataSessions: [Twilio.Wireless.SimDataSession]?
        public var meta: TwilioWirelessContracts.API.V1.Sims.DataSessions.Reply.List.Meta?

        public init(dataSessions: [Twilio.Wireless.SimDataSession]? = nil, meta: TwilioWirelessContracts.API.V1.Sims.DataSessions.Reply.List.Meta? = nil) {
            self.dataSessions = dataSessions
            self.meta = meta
        }
    }
}

extension TwilioWirelessContracts.API.V1.Sims.DataSessions.Reply.List {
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
