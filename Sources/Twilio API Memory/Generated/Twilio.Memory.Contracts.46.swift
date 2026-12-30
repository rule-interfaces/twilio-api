public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.Store.Profile {
    public struct ConversationSummary: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
        package let profileId: String
        package let summaryId: String
    }
}

extension Twilio.Memory.Path.V1.Store.Profile {
    public func conversationSummary(_ summaryId: String) -> Twilio.Memory.Path.V1.Store.Profile.ConversationSummary {
        .init(contract: contract, storeId: storeId, profileId: profileId, summaryId: summaryId)
    }
}

extension Twilio.Memory.Path.V1.Store.Profile.ConversationSummary {
    public func get() async throws(Twilio.Memory.Failure) -> Twilio.Memory.SummaryInfo {
        try await self.contract.v1.stores.profiles.conversationSummaries.get(storeId: self.storeId, profileId: self.profileId, summaryId: self.summaryId).body
    }

    public func update(
        source: String? = nil,
        content: String? = nil,
        occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        conversationId: String? = nil
    ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Reply.Update {
        try await self.contract.v1.stores.profiles.conversationSummaries.update(
            storeId: self.storeId,
            profileId: self.profileId,
            summaryId: self.summaryId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Request.Update(source: source, content: content, occurredAt: occurredAt, conversationId: conversationId)
        )
    }

    public func delete() async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Reply.Delete {
        try await self.contract.v1.stores.profiles.conversationSummaries.delete(storeId: self.storeId, profileId: self.profileId, summaryId: self.summaryId)
    }

    public func getReply() async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.ConversationSummaries.Reply.GetHeaders, Twilio.Memory.SummaryInfo> {
        try await self.contract.v1.stores.profiles.conversationSummaries.get(storeId: self.storeId, profileId: self.profileId, summaryId: self.summaryId)
    }
}
