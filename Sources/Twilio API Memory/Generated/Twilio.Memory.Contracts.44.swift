public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.Store.Profile {
    public struct Observation: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
        package let profileId: String
        package let observationId: String
    }
}

extension Twilio.Memory.Path.V1.Store.Profile {
    public func observation(_ observationId: String) -> Twilio.Memory.Path.V1.Store.Profile.Observation {
        .init(contract: contract, storeId: storeId, profileId: profileId, observationId: observationId)
    }
}

extension Twilio.Memory.Path.V1.Store.Profile.Observation {
    public func get() async throws(Twilio.Memory.Failure) -> Twilio.Memory.ObservationInfo {
        try await self.contract.v1.stores.profiles.observations.get(storeId: self.storeId, profileId: self.profileId, observationId: self.observationId).body
    }

    public func update(
        content: String? = nil,
        occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        source: String? = nil,
        conversationIds: [String]? = nil
    ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.Update {
        try await self.contract.v1.stores.profiles.observations.update(
            storeId: self.storeId,
            profileId: self.profileId,
            observationId: self.observationId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Request.Update(content: content, occurredAt: occurredAt, source: source, conversationIds: conversationIds)
        )
    }

    public func delete() async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.Delete {
        try await self.contract.v1.stores.profiles.observations.delete(storeId: self.storeId, profileId: self.profileId, observationId: self.observationId)
    }

    public func getReply() async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.Observations.Reply.GetHeaders, Twilio.Memory.ObservationInfo> {
        try await self.contract.v1.stores.profiles.observations.get(storeId: self.storeId, profileId: self.profileId, observationId: self.observationId)
    }
}
