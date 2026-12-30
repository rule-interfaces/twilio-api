public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.Store.Profile {
    public struct Traits: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
        package let profileId: String
    }
}

extension Twilio.Memory.Path.V1.Store.Profile {
    public var traits: Twilio.Memory.Path.V1.Store.Profile.Traits { .init(contract: contract, storeId: storeId, profileId: profileId) }
}

extension Twilio.Memory.Path.V1.Store.Profile.Traits {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        orderBy: TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Request.ListQuery.OrderBy? = nil,
        traitGroups: String? = nil
    ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Reply.List {
        try await self.contract.v1.stores.profiles.traits.list(
            storeId: self.storeId,
            profileId: self.profileId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, orderBy: orderBy, traitGroups: traitGroups)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        orderBy: TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Request.ListQuery.OrderBy? = nil,
        traitGroups: String? = nil
    ) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Reply.ListHeaders, TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Reply.List> {
        try await self.contract.v1.stores.profiles.traits.list(
            storeId: self.storeId,
            profileId: self.profileId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Traits.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, orderBy: orderBy, traitGroups: traitGroups)
        )
    }
}
