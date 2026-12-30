public import Coder
public import IETF_RFC_3339
public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1.Room {
    public struct Recordings: Sendable {
        package let contract: TwilioVideoContracts.API
        package let roomSid: String
    }
}

extension Twilio.Video.Path.V1.Room {
    public var recordings: Twilio.Video.Path.V1.Room.Recordings { .init(contract: contract, roomSid: roomSid) }
}

extension Twilio.Video.Path.V1.Room.Recordings {
    public func list(
        status: TwilioVideoContracts.API.V1.Rooms.Recordings.Request.ListQuery.Status? = nil,
        sourceSid: String? = nil,
        dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Video.Failure) -> TwilioVideoContracts.API.V1.Rooms.Recordings.Reply.List {
        try await self.contract.v1.rooms.recordings.list(
            roomSid: self.roomSid,
            TwilioVideoContracts.API.V1.Rooms.Recordings.Request.ListQuery(
                status: status,
                sourceSid: sourceSid,
                dateCreatedAfter: dateCreatedAfter,
                dateCreatedBefore: dateCreatedBefore,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
