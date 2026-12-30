public import Coder
public import IETF_RFC_3339
public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1.Room {
    public struct Participants: Sendable {
        package let contract: TwilioVideoContracts.API
        package let roomSid: String
    }
}

extension Twilio.Video.Path.V1.Room {
    public var participants: Twilio.Video.Path.V1.Room.Participants { .init(contract: contract, roomSid: roomSid) }
}

extension Twilio.Video.Path.V1.Room.Participants {
    public func list(
        status: TwilioVideoContracts.API.V1.Rooms.Participants.Request.ListQuery.Status? = nil,
        identity: String? = nil,
        dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Video.Failure) -> TwilioVideoContracts.API.V1.Rooms.Participants.Reply.List {
        try await self.contract.v1.rooms.participants.list(
            roomSid: self.roomSid,
            TwilioVideoContracts.API.V1.Rooms.Participants.Request.ListQuery(
                status: status,
                identity: identity,
                dateCreatedAfter: dateCreatedAfter,
                dateCreatedBefore: dateCreatedBefore,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
