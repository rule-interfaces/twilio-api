public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import JSON
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.Store {
    public struct Profile: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
        package let profileId: String
    }
}

extension Twilio.Memory.Path.V1.Store {
    public func profile(_ profileId: String) -> Twilio.Memory.Path.V1.Store.Profile { .init(contract: contract, storeId: storeId, profileId: profileId) }
}

extension Twilio.Memory.Path.V1.Store.Profile {
    public func get(traitGroups: String? = nil) async throws(Twilio.Memory.Failure) -> Twilio.Memory.Profile {
        try await self.contract.v1.stores.profiles.get(storeId: self.storeId, profileId: self.profileId, TwilioMemoryContracts.API.V1.Stores.Profiles.Request.GetQuery(traitGroups: traitGroups)).body
    }

    public func update(traits: [String: [String: JSON]]? = nil) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.Update {
        try await self.contract.v1.stores.profiles.update(storeId: self.storeId, profileId: self.profileId, TwilioMemoryContracts.API.V1.Stores.Profiles.Request.Update(traits: traits))
    }

    public func delete() async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.Delete {
        try await self.contract.v1.stores.profiles.delete(storeId: self.storeId, profileId: self.profileId)
    }

    public func recall(
        conversationId: String? = nil,
        query: String? = nil,
        beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        communicationsLimit: Int64? = nil,
        observationsLimit: Int64? = nil,
        summariesLimit: Int64? = nil,
        relevanceThreshold: Double? = nil,
        acceptEncoding: String? = nil,
        contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Request.RecallHeaders.Values.ContentEncoding? = nil
    ) async throws(Twilio.Memory.Failure) -> Twilio.Memory.MemoryRetrievalResponse {
        try await self.contract.v1.stores.profiles.recall(
            storeId: self.storeId,
            profileId: self.profileId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Request.RecallHeaders(acceptEncoding: acceptEncoding, contentEncoding: contentEncoding),
            TwilioMemoryContracts.API.V1.Stores.Profiles.Request.Recall(
                conversationId: conversationId,
                query: query,
                beginDate: beginDate,
                endDate: endDate,
                communicationsLimit: communicationsLimit,
                observationsLimit: observationsLimit,
                summariesLimit: summariesLimit,
                relevanceThreshold: relevanceThreshold
            )
        ).body
    }

    public func getReply(traitGroups: String? = nil) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.GetHeaders, Twilio.Memory.Profile> {
        try await self.contract.v1.stores.profiles.get(storeId: self.storeId, profileId: self.profileId, TwilioMemoryContracts.API.V1.Stores.Profiles.Request.GetQuery(traitGroups: traitGroups))
    }

    public func recallReply(
        conversationId: String? = nil,
        query: String? = nil,
        beginDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        communicationsLimit: Int64? = nil,
        observationsLimit: Int64? = nil,
        summariesLimit: Int64? = nil,
        relevanceThreshold: Double? = nil,
        acceptEncoding: String? = nil,
        contentEncoding: TwilioMemoryContracts.API.V1.Stores.Profiles.Request.RecallHeaders.Values.ContentEncoding? = nil
    ) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.Reply.RecallHeaders, Twilio.Memory.MemoryRetrievalResponse> {
        try await self.contract.v1.stores.profiles.recall(
            storeId: self.storeId,
            profileId: self.profileId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Request.RecallHeaders(acceptEncoding: acceptEncoding, contentEncoding: contentEncoding),
            TwilioMemoryContracts.API.V1.Stores.Profiles.Request.Recall(
                conversationId: conversationId,
                query: query,
                beginDate: beginDate,
                endDate: endDate,
                communicationsLimit: communicationsLimit,
                observationsLimit: observationsLimit,
                summariesLimit: summariesLimit,
                relevanceThreshold: relevanceThreshold
            )
        )
    }
}
