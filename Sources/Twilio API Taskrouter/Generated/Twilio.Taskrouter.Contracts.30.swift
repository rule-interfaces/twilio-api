public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace {
    public struct Activities: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace {
    public var activities: Twilio.Taskrouter.Path.V1.Workspace.Activities { .init(contract: contract, workspaceSid: workspaceSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Activities {
    public func list(
        friendlyName: String? = nil,
        available: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Reply.List {
        try await self.contract.v1.workspaces.activities.list(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Request.ListQuery(friendlyName: friendlyName, available: available, pageSize: pageSize, page: page, pageToken: pageToken)
        ).body
    }

    public func create(friendlyName: String, available: Bool? = nil) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceActivity {
        try await self.contract.v1.workspaces.activities.create(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Request.Create(friendlyName: friendlyName, available: available)
        ).body
    }

    public func listReply(
        friendlyName: String? = nil,
        available: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Reply.ListHeaders, TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Reply.List>
    {
        try await self.contract.v1.workspaces.activities.list(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Request.ListQuery(friendlyName: friendlyName, available: available, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func createReply(
        friendlyName: String,
        available: Bool? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Reply.CreateHeaders, Twilio.Taskrouter.WorkspaceActivity> {
        try await self.contract.v1.workspaces.activities.create(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Request.Create(friendlyName: friendlyName, available: available)
        )
    }
}
