public import Coder
public import IETF_RFC_3339
public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V1.Video {
    public struct Rooms: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V1.Video {
    public var rooms: Twilio.Insights.Path.V1.Video.Rooms { .init(contract: contract) }
}

extension Twilio.Insights.Path.V1.Video.Rooms {
    public func list(
        roomType: [TwilioInsightsContracts.API.V1.Video.Rooms.Request.ListQuery.RoomType]? = nil,
        codec: [TwilioInsightsContracts.API.V1.Video.Rooms.Request.ListQuery.Codec]? = nil,
        roomName: String? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Insights.Failure) -> TwilioInsightsContracts.API.V1.Video.Rooms.Reply.List {
        try await self.contract.v1.video.rooms.list(
            TwilioInsightsContracts.API.V1.Video.Rooms.Request.ListQuery(
                roomType: roomType,
                codec: codec,
                roomName: roomName,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
