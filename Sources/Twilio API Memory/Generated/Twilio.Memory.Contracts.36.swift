public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.Store.Profiles {
    public struct Imports: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
    }
}

extension Twilio.Memory.Path.V1.Store.Profiles {
    public var imports: Twilio.Memory.Path.V1.Store.Profiles.Imports { .init(contract: contract, storeId: storeId) }
}

extension Twilio.Memory.Path.V1.Store.Profiles.Imports {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        orderBy: TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Request.ListQuery.OrderBy? = nil
    ) async throws(Twilio.Memory.Failure) -> TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.List {
        try await self.contract.v1.stores.profiles.imports.list(
            storeId: self.storeId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, orderBy: orderBy)
        )
    }

    public func create(filename: String, fileSize: Int64, columnMappings: [Twilio.Memory.ColumnMappingItem]) async throws(Twilio.Memory.Failure) -> Twilio.Memory.ProfileImportCreatedResponse {
        try await self.contract.v1.stores.profiles.imports.create(
            storeId: self.storeId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Request.Create(filename: filename, fileSize: fileSize, columnMappings: columnMappings)
        ).body
    }

    public func createReply(
        filename: String,
        fileSize: Int64,
        columnMappings: [Twilio.Memory.ColumnMappingItem]
    ) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Reply.CreateHeaders, Twilio.Memory.ProfileImportCreatedResponse> {
        try await self.contract.v1.stores.profiles.imports.create(
            storeId: self.storeId,
            TwilioMemoryContracts.API.V1.Stores.Profiles.Imports.Request.Create(filename: filename, fileSize: fileSize, columnMappings: columnMappings)
        )
    }
}
