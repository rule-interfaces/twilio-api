public import Twilio_API_IAM_Types

extension Twilio.IAM.Path.V1.Role {
    public struct Permissions: Sendable {
        package let contract: TwilioIAMContracts.API
        package let roleSid: String
    }
}

extension Twilio.IAM.Path.V1.Role {
    public var permissions: Twilio.IAM.Path.V1.Role.Permissions { .init(contract: contract, roleSid: roleSid) }
}

extension Twilio.IAM.Path.V1.Role.Permissions {
    public func list(pageSize: Int32? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.IAM.Failure) -> TwilioIAMContracts.API.V1.Roles.Permissions.Reply.List {
        try await self.contract.v1.roles.permissions.list(roleSid: self.roleSid, TwilioIAMContracts.API.V1.Roles.Permissions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
