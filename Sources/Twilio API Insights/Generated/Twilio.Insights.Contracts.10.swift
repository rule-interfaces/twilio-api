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
public import Twilio_API_Insights_Types

extension TwilioInsightsContracts.API.V1.Video.Rooms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Participants: Participants.Interface, Sendable {
        public protocol Interface {
            func get(roomSid: String, participantSid: String) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary
            func list(
                roomSid: String,
                _ query: TwilioInsightsContracts.API.V1.Video.Rooms.Participants.Request.ListQuery
            ) async throws(Twilio.Insights.Failure) -> TwilioInsightsContracts.API.V1.Video.Rooms.Participants.Reply.List
        }
    }
}

extension TwilioInsightsContracts.API.V1.Video.Rooms.Participants: HTTP.Interface {}

extension TwilioInsightsContracts.API.V1.Video.Rooms.Participants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Video/Rooms"
        \.roomSid
        "Participants"
        \.participantSid
    }
}

extension TwilioInsightsContracts.API.V1.Video.Rooms.Participants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Video/Rooms"
        \.roomSid
        "Participants"
        HTTP.Query.form(TwilioInsightsContracts.API.V1.Video.Rooms.Participants.Request.ListQuery.self)
    }
}

extension TwilioInsightsContracts.API.V1.Video.Rooms.Participants {
    public enum Request {}
}

extension TwilioInsightsContracts.API.V1.Video.Rooms.Participants.Request {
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

extension TwilioInsightsContracts.API.V1.Video.Rooms.Participants {
    public enum Reply {}
}

extension TwilioInsightsContracts.API.V1.Video.Rooms.Participants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var participants: [Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary]?
        public var meta: TwilioInsightsContracts.API.V1.Video.Rooms.Participants.Reply.List.Meta?

        public init(participants: [Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary]? = nil, meta: TwilioInsightsContracts.API.V1.Video.Rooms.Participants.Reply.List.Meta? = nil) {
            self.participants = participants
            self.meta = meta
        }
    }
}

extension TwilioInsightsContracts.API.V1.Video.Rooms.Participants.Reply.List {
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
