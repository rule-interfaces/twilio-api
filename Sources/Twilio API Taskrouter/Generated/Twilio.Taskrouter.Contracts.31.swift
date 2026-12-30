public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace {
    public struct Events: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace {
    public var events: Twilio.Taskrouter.Path.V1.Workspace.Events { .init(contract: contract, workspaceSid: workspaceSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Events {
    public func list(
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        eventType: String? = nil,
        minutes: Int64? = nil,
        reservationSid: String? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        taskQueueSid: String? = nil,
        taskSid: String? = nil,
        workerSid: String? = nil,
        workflowSid: String? = nil,
        taskChannel: String? = nil,
        sid: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> TwilioTaskrouterContracts.API.V1.Workspaces.Events.Reply.List {
        try await self.contract.v1.workspaces.events.list(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Events.Request.ListQuery(
                endDate: endDate,
                eventType: eventType,
                minutes: minutes,
                reservationSid: reservationSid,
                startDate: startDate,
                taskQueueSid: taskQueueSid,
                taskSid: taskSid,
                workerSid: workerSid,
                workflowSid: workflowSid,
                taskChannel: taskChannel,
                sid: sid,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        ).body
    }

    public func listReply(
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        eventType: String? = nil,
        minutes: Int64? = nil,
        reservationSid: String? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        taskQueueSid: String? = nil,
        taskSid: String? = nil,
        workerSid: String? = nil,
        workflowSid: String? = nil,
        taskChannel: String? = nil,
        sid: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Events.Reply.ListHeaders, TwilioTaskrouterContracts.API.V1.Workspaces.Events.Reply.List>
    {
        try await self.contract.v1.workspaces.events.list(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Events.Request.ListQuery(
                endDate: endDate,
                eventType: eventType,
                minutes: minutes,
                reservationSid: reservationSid,
                startDate: startDate,
                taskQueueSid: taskQueueSid,
                taskSid: taskSid,
                workerSid: workerSid,
                workflowSid: workflowSid,
                taskChannel: taskChannel,
                sid: sid,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
