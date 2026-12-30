public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.Store.Profile.Observation {
    public struct Revisions: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
        package let profileId: String
        package let observationId: String
    }
}

extension Twilio.Memory.Path.V1.Store.Profile.Observation {
    public var revisions: Twilio.Memory.Path.V1.Store.Profile.Observation.Revisions { .init(contract: contract, storeId: storeId, profileId: profileId, observationId: observationId) }
}

extension Twilio.Memory.Path.V1.Store.Profile.Observation.Revisions {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        acceptEncoding: String? = nil
    ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply.List {
        try await self.contract.v1.stores.profiles.observations.revisions.list(
            storeId: self.storeId,
            profileId: self.profileId,
            observationId: self.observationId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Request.ListQuery(pageSize: pageSize, pageToken: pageToken),
            TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Request.ListHeaders(acceptEncoding: acceptEncoding)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        acceptEncoding: String? = nil
    ) async throws(Twilio.Memory.Failure)
        -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply.ListHeaders, TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Reply.List>
    {
        try await self.contract.v1.stores.profiles.observations.revisions.list(
            storeId: self.storeId,
            profileId: self.profileId,
            observationId: self.observationId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Request.ListQuery(pageSize: pageSize, pageToken: pageToken),
            TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Revisions.Request.ListHeaders(acceptEncoding: acceptEncoding)
        )
    }
}
