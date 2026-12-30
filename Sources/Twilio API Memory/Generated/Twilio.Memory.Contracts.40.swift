public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.Store.Profile {
    public struct Observations: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
        package let profileId: String
    }
}

extension Twilio.Memory.Path.V1.Store.Profile {
    public var observations: Twilio.Memory.Path.V1.Store.Profile.Observations { .init(contract: contract, storeId: storeId, profileId: profileId) }
}

extension Twilio.Memory.Path.V1.Store.Profile.Observations {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        orderBy: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.ListQuery.OrderBy? = nil,
        source: String? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        conversationId: String? = nil,
        acceptEncoding: String? = nil
    ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.List {
        try await self.contract.v1.stores.profiles.observations.list(
            storeId: self.storeId,
            profileId: self.profileId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.ListQuery(
                pageSize: pageSize,
                pageToken: pageToken,
                orderBy: orderBy,
                source: source,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                conversationId: conversationId
            ),
            TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.ListHeaders(acceptEncoding: acceptEncoding)
        ).body
    }

    public func create(
        observations: [Twilio.Memory.ObservationCreateRequest],
        acceptEncoding: String? = nil,
        contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.CreateHeaders.Values.ContentEncoding? = nil
    ) async throws(Twilio.Memory.Failure) -> Twilio.Memory.ObservationCreatedResponse {
        try await self.contract.v1.stores.profiles.observations.create(
            storeId: self.storeId,
            profileId: self.profileId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.CreateHeaders(acceptEncoding: acceptEncoding, contentEncoding: contentEncoding),
            TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.Create(observations: observations)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        orderBy: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.ListQuery.OrderBy? = nil,
        source: String? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        conversationId: String? = nil,
        acceptEncoding: String? = nil
    ) async throws(Twilio.Memory.Failure)
        -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.ListHeaders, TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.List>
    {
        try await self.contract.v1.stores.profiles.observations.list(
            storeId: self.storeId,
            profileId: self.profileId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.ListQuery(
                pageSize: pageSize,
                pageToken: pageToken,
                orderBy: orderBy,
                source: source,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                conversationId: conversationId
            ),
            TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.ListHeaders(acceptEncoding: acceptEncoding)
        )
    }

    public func createReply(
        observations: [Twilio.Memory.ObservationCreateRequest],
        acceptEncoding: String? = nil,
        contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.CreateHeaders.Values.ContentEncoding? = nil
    ) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.CreateHeaders, Twilio.Memory.ObservationCreatedResponse> {
        try await self.contract.v1.stores.profiles.observations.create(
            storeId: self.storeId,
            profileId: self.profileId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.CreateHeaders(acceptEncoding: acceptEncoding, contentEncoding: contentEncoding),
            TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.Create(observations: observations)
        )
    }
}
