public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace {
    public struct Tasks: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace {
    public var tasks: Twilio.Taskrouter.Path.V1.Workspace.Tasks { .init(contract: contract, workspaceSid: workspaceSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Tasks {
    public func list(
        priority: Int64? = nil,
        assignmentStatus: [String]? = nil,
        workflowSid: String? = nil,
        workflowName: String? = nil,
        taskQueueSid: String? = nil,
        taskQueueName: String? = nil,
        evaluateTaskAttributes: String? = nil,
        routingTarget: String? = nil,
        ordering: String? = nil,
        hasAddons: Bool? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.List {
        try await self.contract.v1.workspaces.tasks.list(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.ListQuery(
                priority: priority,
                assignmentStatus: assignmentStatus,
                workflowSid: workflowSid,
                workflowName: workflowName,
                taskQueueSid: taskQueueSid,
                taskQueueName: taskQueueName,
                evaluateTaskAttributes: evaluateTaskAttributes,
                routingTarget: routingTarget,
                ordering: ordering,
                hasAddons: hasAddons,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        ).body
    }

    public func create(
        timeout: Int64? = nil,
        priority: Int64? = nil,
        taskChannel: String? = nil,
        workflowSid: String? = nil,
        attributes: String? = nil,
        virtualStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        routingTarget: String? = nil,
        ignoreCapacity: String? = nil,
        taskQueueSid: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceTask {
        try await self.contract.v1.workspaces.tasks.create(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.Create(
                timeout: timeout,
                priority: priority,
                taskChannel: taskChannel,
                workflowSid: workflowSid,
                attributes: attributes,
                virtualStartTime: virtualStartTime,
                routingTarget: routingTarget,
                ignoreCapacity: ignoreCapacity,
                taskQueueSid: taskQueueSid
            )
        ).body
    }

    public func listReply(
        priority: Int64? = nil,
        assignmentStatus: [String]? = nil,
        workflowSid: String? = nil,
        workflowName: String? = nil,
        taskQueueSid: String? = nil,
        taskQueueName: String? = nil,
        evaluateTaskAttributes: String? = nil,
        routingTarget: String? = nil,
        ordering: String? = nil,
        hasAddons: Bool? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.ListHeaders, TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.List> {
        try await self.contract.v1.workspaces.tasks.list(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.ListQuery(
                priority: priority,
                assignmentStatus: assignmentStatus,
                workflowSid: workflowSid,
                workflowName: workflowName,
                taskQueueSid: taskQueueSid,
                taskQueueName: taskQueueName,
                evaluateTaskAttributes: evaluateTaskAttributes,
                routingTarget: routingTarget,
                ordering: ordering,
                hasAddons: hasAddons,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func createReply(
        timeout: Int64? = nil,
        priority: Int64? = nil,
        taskChannel: String? = nil,
        workflowSid: String? = nil,
        attributes: String? = nil,
        virtualStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        routingTarget: String? = nil,
        ignoreCapacity: String? = nil,
        taskQueueSid: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.CreateHeaders, Twilio.Taskrouter.WorkspaceTask> {
        try await self.contract.v1.workspaces.tasks.create(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.Create(
                timeout: timeout,
                priority: priority,
                taskChannel: taskChannel,
                workflowSid: workflowSid,
                attributes: attributes,
                virtualStartTime: virtualStartTime,
                routingTarget: routingTarget,
                ignoreCapacity: ignoreCapacity,
                taskQueueSid: taskQueueSid
            )
        )
    }
}
