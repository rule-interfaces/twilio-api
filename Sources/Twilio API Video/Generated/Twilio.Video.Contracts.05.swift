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
public import Twilio_API_Video_Types

extension TwilioVideoContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recordings: Recordings.Interface, Sendable {
        public protocol Interface {
            func get(sid: String) async throws(Twilio.Video.Failure) -> Twilio.Video.Recording
            func delete(sid: String) async throws(Twilio.Video.Failure)
            func list(_ query: TwilioVideoContracts.API.V1.Recordings.Request.ListQuery) async throws(Twilio.Video.Failure) -> TwilioVideoContracts.API.V1.Recordings.Reply.List
        }
    }
}

extension TwilioVideoContracts.API.V1.Recordings: HTTP.Interface {}

extension TwilioVideoContracts.API.V1.Recordings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Recordings"
        \.sid
    }
}

extension TwilioVideoContracts.API.V1.Recordings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Recordings"
        \.sid
    }
}

extension TwilioVideoContracts.API.V1.Recordings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Recordings"
        HTTP.Query.form(TwilioVideoContracts.API.V1.Recordings.Request.ListQuery.self)
    }
}

extension TwilioVideoContracts.API.V1.Recordings {
    public enum Request {}
}

extension TwilioVideoContracts.API.V1.Recordings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioVideoContracts.API.V1.Recordings.Request.ListQuery.Status?
        @Named("SourceSid")
        public var sourceSid: String?
        @Named("GroupingSid")
        public var groupingSid: [String]?
        @Named("DateCreatedAfter")
        public var dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateCreatedBefore")
        public var dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("MediaType")
        public var mediaType: TwilioVideoContracts.API.V1.Recordings.Request.ListQuery.MediaType?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            status: TwilioVideoContracts.API.V1.Recordings.Request.ListQuery.Status? = nil,
            sourceSid: String? = nil,
            groupingSid: [String]? = nil,
            dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mediaType: TwilioVideoContracts.API.V1.Recordings.Request.ListQuery.MediaType? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.status = status
            self.sourceSid = sourceSid
            self.groupingSid = groupingSid
            self.dateCreatedAfter = dateCreatedAfter
            self.dateCreatedBefore = dateCreatedBefore
            self.mediaType = mediaType
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioVideoContracts.API.V1.Recordings {
    public enum Reply {}
}

extension TwilioVideoContracts.API.V1.Recordings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var recordings: [Twilio.Video.Recording]?
        public var meta: TwilioVideoContracts.API.V1.Recordings.Reply.List.Meta?

        public init(recordings: [Twilio.Video.Recording]? = nil, meta: TwilioVideoContracts.API.V1.Recordings.Reply.List.Meta? = nil) {
            self.recordings = recordings
            self.meta = meta
        }
    }
}

extension TwilioVideoContracts.API.V1.Recordings.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioVideoContracts.API.V1.Recordings.Request.ListQuery.MediaType {
    public var description: String { rawValue }
}

extension TwilioVideoContracts.API.V1.Recordings.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case processing
        case completed
        case deleted
        case failed
    }
}

extension TwilioVideoContracts.API.V1.Recordings.Request.ListQuery {
    public enum MediaType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case audio
        case video
        case data
    }
}

extension TwilioVideoContracts.API.V1.Recordings.Reply.List {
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
