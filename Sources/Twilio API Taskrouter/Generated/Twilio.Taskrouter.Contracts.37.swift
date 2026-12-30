public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace {
    public struct Workers: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace {
    public var workers: Twilio.Taskrouter.Path.V1.Workspace.Workers { .init(contract: contract, workspaceSid: workspaceSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Workers {
    public func list(
        activityName: String? = nil,
        activitySid: String? = nil,
        available: String? = nil,
        friendlyName: String? = nil,
        targetWorkersExpression: String? = nil,
        taskQueueName: String? = nil,
        taskQueueSid: String? = nil,
        ordering: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.List {
        try await self.contract.v1.workspaces.workers.list(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.ListQuery(
                activityName: activityName,
                activitySid: activitySid,
                available: available,
                friendlyName: friendlyName,
                targetWorkersExpression: targetWorkersExpression,
                taskQueueName: taskQueueName,
                taskQueueSid: taskQueueSid,
                ordering: ordering,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        ).body
    }

    public func create(friendlyName: String, activitySid: String? = nil, attributes: String? = nil) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceWorker {
        try await self.contract.v1.workspaces.workers.create(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.Create(friendlyName: friendlyName, activitySid: activitySid, attributes: attributes)
        ).body
    }

    public func listReply(
        activityName: String? = nil,
        activitySid: String? = nil,
        available: String? = nil,
        friendlyName: String? = nil,
        targetWorkersExpression: String? = nil,
        taskQueueName: String? = nil,
        taskQueueSid: String? = nil,
        ordering: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.ListHeaders, TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.List>
    {
        try await self.contract.v1.workspaces.workers.list(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.ListQuery(
                activityName: activityName,
                activitySid: activitySid,
                available: available,
                friendlyName: friendlyName,
                targetWorkersExpression: targetWorkersExpression,
                taskQueueName: taskQueueName,
                taskQueueSid: taskQueueSid,
                ordering: ordering,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func createReply(
        friendlyName: String,
        activitySid: String? = nil,
        attributes: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.CreateHeaders, Twilio.Taskrouter.WorkspaceWorker> {
        try await self.contract.v1.workspaces.workers.create(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.Create(friendlyName: friendlyName, activitySid: activitySid, attributes: attributes)
        )
    }
}
