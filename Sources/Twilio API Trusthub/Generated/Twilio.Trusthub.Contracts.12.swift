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
public import Twilio_API_Trusthub_Types

extension TwilioTrusthubContracts.API.V1.CustomerProfiles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ChannelEndpointAssignments: ChannelEndpointAssignments.Interface, Sendable {
        public protocol Interface {
            func list(
                customerProfileSid: String,
                _ query: TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Request.ListQuery
            ) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Reply.List
            func create(
                customerProfileSid: String,
                _ request: TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Request.Create
            ) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfileChannelEndpointAssignment
            func get(customerProfileSid: String, sid: String) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfileChannelEndpointAssignment
            func delete(customerProfileSid: String, sid: String) async throws(Twilio.Trusthub.Failure)
        }
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments: HTTP.Interface {}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/CustomerProfiles"
        \.customerProfileSid
        "ChannelEndpointAssignments"
        HTTP.Query.form(TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Request.ListQuery.self)
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/CustomerProfiles"
        \.customerProfileSid
        "ChannelEndpointAssignments"
        HTTP.Body.form(TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Request.Create.self)
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/CustomerProfiles"
        \.customerProfileSid
        "ChannelEndpointAssignments"
        \.sid
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/CustomerProfiles"
        \.customerProfileSid
        "ChannelEndpointAssignments"
        \.sid
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments {
    public enum Request {}
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("ChannelEndpointSid")
        public var channelEndpointSid: String?
        @Named("ChannelEndpointSids")
        public var channelEndpointSids: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(channelEndpointSid: String? = nil, channelEndpointSids: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.channelEndpointSid = channelEndpointSid
            self.channelEndpointSids = channelEndpointSids
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("ChannelEndpointType")
        public var channelEndpointType: String
        @Named("ChannelEndpointSid")
        public var channelEndpointSid: String

        public init(channelEndpointType: String, channelEndpointSid: String) {
            self.channelEndpointType = channelEndpointType
            self.channelEndpointSid = channelEndpointSid
        }
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments {
    public enum Reply {}
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var results: [Twilio.Trusthub.CustomerProfileChannelEndpointAssignment]?
        public var meta: TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Reply.List.Meta?

        public init(
            results: [Twilio.Trusthub.CustomerProfileChannelEndpointAssignment]? = nil,
            meta: TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Reply.List.Meta? = nil
        ) {
            self.results = results
            self.meta = meta
        }
    }
}

extension TwilioTrusthubContracts.API.V1.CustomerProfiles.ChannelEndpointAssignments.Reply.List {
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
