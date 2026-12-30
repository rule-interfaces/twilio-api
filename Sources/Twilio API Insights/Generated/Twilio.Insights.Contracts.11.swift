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
public import Twilio_API_Insights_Types

extension TwilioInsightsContracts.API.V1.Video {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rooms: Rooms.Interface, Sendable {
        public protocol Interface {
            var participants: TwilioInsightsContracts.API.V1.Video.Rooms.Participants { get }
            func get(roomSid: String) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1VideoRoomSummary
            func list(_ query: TwilioInsightsContracts.API.V1.Video.Rooms.Request.ListQuery) async throws(Twilio.Insights.Failure) -> TwilioInsightsContracts.API.V1.Video.Rooms.Reply.List
        }
    }
}

extension TwilioInsightsContracts.API.V1.Video.Rooms: HTTP.Interface {}

extension TwilioInsightsContracts.API.V1.Video.Rooms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Video/Rooms"
        \.roomSid
    }
}

extension TwilioInsightsContracts.API.V1.Video.Rooms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Video/Rooms"
        HTTP.Query.form(TwilioInsightsContracts.API.V1.Video.Rooms.Request.ListQuery.self)
    }
}

extension TwilioInsightsContracts.API.V1.Video.Rooms {
    public enum Request {}
}

extension TwilioInsightsContracts.API.V1.Video.Rooms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("RoomType")
        public var roomType: [TwilioInsightsContracts.API.V1.Video.Rooms.Request.ListQuery.RoomType]?
        @Named("Codec")
        public var codec: [TwilioInsightsContracts.API.V1.Video.Rooms.Request.ListQuery.Codec]?
        @Named("RoomName")
        public var roomName: String?
        @Named("CreatedAfter")
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("CreatedBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            roomType: [TwilioInsightsContracts.API.V1.Video.Rooms.Request.ListQuery.RoomType]? = nil,
            codec: [TwilioInsightsContracts.API.V1.Video.Rooms.Request.ListQuery.Codec]? = nil,
            roomName: String? = nil,
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.roomType = roomType
            self.codec = codec
            self.roomName = roomName
            self.createdAfter = createdAfter
            self.createdBefore = createdBefore
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioInsightsContracts.API.V1.Video.Rooms {
    public enum Reply {}
}

extension TwilioInsightsContracts.API.V1.Video.Rooms.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var rooms: [Twilio.Insights.V1VideoRoomSummary]?
        public var meta: TwilioInsightsContracts.API.V1.Video.Rooms.Reply.List.Meta?

        public init(rooms: [Twilio.Insights.V1VideoRoomSummary]? = nil, meta: TwilioInsightsContracts.API.V1.Video.Rooms.Reply.List.Meta? = nil) {
            self.rooms = rooms
            self.meta = meta
        }
    }
}

extension TwilioInsightsContracts.API.V1.Video.Rooms.Request.ListQuery.RoomType {
    public var description: String { rawValue }
}

extension TwilioInsightsContracts.API.V1.Video.Rooms.Request.ListQuery.Codec {
    public var description: String { rawValue }
}

extension TwilioInsightsContracts.API.V1.Video.Rooms.Request.ListQuery {
    public enum RoomType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case go
        case peerToPeer = "peer_to_peer"
        case group
        case groupSmall = "group_small"
    }
}

extension TwilioInsightsContracts.API.V1.Video.Rooms.Request.ListQuery {
    public enum Codec: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case vp8 = "VP8"
        case h264 = "H264"
        case vp9 = "VP9"
        case opus
    }
}

extension TwilioInsightsContracts.API.V1.Video.Rooms.Reply.List {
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
