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
public import Twilio_API_Video_Types

extension TwilioVideoContracts.API.V1.Rooms.Participants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SubscribedTracks: SubscribedTracks.Interface, Sendable {
        public protocol Interface {
            func get(roomSid: String, participantSid: String, sid: String) async throws(Twilio.Video.Failure) -> Twilio.Video.RoomParticipantSubscribedTrack
            func list(
                roomSid: String,
                participantSid: String,
                _ query: TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks.Request.ListQuery
            ) async throws(Twilio.Video.Failure) -> TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks.Reply.List
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks: HTTP.Interface {}

extension TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Rooms"
        \.roomSid
        "Participants"
        \.participantSid
        "SubscribedTracks"
        \.sid
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Rooms"
        \.roomSid
        "Participants"
        \.participantSid
        "SubscribedTracks"
        HTTP.Query.form(TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks.Request.ListQuery.self)
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks {
    public enum Request {}
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks.Request {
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

extension TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks {
    public enum Reply {}
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var subscribedTracks: [Twilio.Video.RoomParticipantSubscribedTrack]?
        public var meta: TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks.Reply.List.Meta?

        public init(subscribedTracks: [Twilio.Video.RoomParticipantSubscribedTrack]? = nil, meta: TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks.Reply.List.Meta? = nil) {
            self.subscribedTracks = subscribedTracks
            self.meta = meta
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks.Reply.List {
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
