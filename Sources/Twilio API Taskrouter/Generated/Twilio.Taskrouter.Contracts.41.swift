public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace {
    public struct Workflows: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace {
    public var workflows: Twilio.Taskrouter.Path.V1.Workspace.Workflows { .init(contract: contract, workspaceSid: workspaceSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Workflows {
    public func list(
        friendlyName: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Reply.List {
        try await self.contract.v1.workspaces.workflows.list(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Request.ListQuery(friendlyName: friendlyName, pageSize: pageSize, page: page, pageToken: pageToken)
        ).body
    }

    public func create(
        friendlyName: String,
        configuration: String,
        assignmentCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        fallbackAssignmentCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        taskReservationTimeout: Int64? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceWorkflow {
        try await self.contract.v1.workspaces.workflows.create(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Request.Create(
                friendlyName: friendlyName,
                configuration: configuration,
                assignmentCallbackUrl: assignmentCallbackUrl,
                fallbackAssignmentCallbackUrl: fallbackAssignmentCallbackUrl,
                taskReservationTimeout: taskReservationTimeout
            )
        ).body
    }

    public func listReply(
        friendlyName: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Reply.ListHeaders, TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Reply.List>
    {
        try await self.contract.v1.workspaces.workflows.list(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Request.ListQuery(friendlyName: friendlyName, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func createReply(
        friendlyName: String,
        configuration: String,
        assignmentCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        fallbackAssignmentCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        taskReservationTimeout: Int64? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Reply.CreateHeaders, Twilio.Taskrouter.WorkspaceWorkflow> {
        try await self.contract.v1.workspaces.workflows.create(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Request.Create(
                friendlyName: friendlyName,
                configuration: configuration,
                assignmentCallbackUrl: assignmentCallbackUrl,
                fallbackAssignmentCallbackUrl: fallbackAssignmentCallbackUrl,
                taskReservationTimeout: taskReservationTimeout
            )
        )
    }
}
