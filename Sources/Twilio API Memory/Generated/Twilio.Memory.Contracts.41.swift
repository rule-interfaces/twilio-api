public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.Store.Profile {
    public struct ConversationSummaries: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
        package let profileId: String
    }
}

extension Twilio.Memory.Path.V1.Store.Profile {
    public var conversationSummaries: Twilio.Memory.Path.V1.Store.Profile.ConversationSummaries { .init(contract: contract, storeId: storeId, profileId: profileId) }
}

extension Twilio.Memory.Path.V1.Store.Profile.ConversationSummaries {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        conversationId: String? = nil,
        acceptEncoding: String? = nil
    ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Reply.List {
        try await self.contract.v1.stores.profiles.conversationSummaries.list(
            storeId: self.storeId,
            profileId: self.profileId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, conversationId: conversationId),
            TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Request.ListHeaders(acceptEncoding: acceptEncoding)
        ).body
    }

    public func create(
        summaries: [Twilio.Memory.SummaryCore],
        acceptEncoding: String? = nil,
        contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Request.CreateHeaders.Values.ContentEncoding? = nil
    ) async throws(Twilio.Memory.Failure) -> Twilio.Memory.SummariesCreatedResponse {
        try await self.contract.v1.stores.profiles.conversationSummaries.create(
            storeId: self.storeId,
            profileId: self.profileId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Request.CreateHeaders(acceptEncoding: acceptEncoding, contentEncoding: contentEncoding),
            TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Request.Create(summaries: summaries)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        conversationId: String? = nil,
        acceptEncoding: String? = nil
    ) async throws(Twilio.Memory.Failure)
        -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Reply.ListHeaders, TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Reply.List>
    {
        try await self.contract.v1.stores.profiles.conversationSummaries.list(
            storeId: self.storeId,
            profileId: self.profileId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, conversationId: conversationId),
            TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Request.ListHeaders(acceptEncoding: acceptEncoding)
        )
    }

    public func createReply(
        summaries: [Twilio.Memory.SummaryCore],
        acceptEncoding: String? = nil,
        contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Request.CreateHeaders.Values.ContentEncoding? = nil
    ) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Reply.CreateHeaders, Twilio.Memory.SummariesCreatedResponse> {
        try await self.contract.v1.stores.profiles.conversationSummaries.create(
            storeId: self.storeId,
            profileId: self.profileId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Request.CreateHeaders(acceptEncoding: acceptEncoding, contentEncoding: contentEncoding),
            TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Request.Create(summaries: summaries)
        )
    }
}
