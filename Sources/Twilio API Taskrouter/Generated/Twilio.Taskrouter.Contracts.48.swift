public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace.Task {
    public struct Reservations: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let taskSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Task {
    public var reservations: Twilio.Taskrouter.Path.V1.Workspace.Task.Reservations { .init(contract: contract, workspaceSid: workspaceSid, taskSid: taskSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Task.Reservations {
    public func list(
        reservationStatus: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.ListQuery.ReservationStatus? = nil,
        workerSid: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.List {
        try await self.contract.v1.workspaces.tasks.reservations.list(
            workspaceSid: self.workspaceSid,
            taskSid: self.taskSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.ListQuery(
                reservationStatus: reservationStatus,
                workerSid: workerSid,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        ).body
    }

    public func listReply(
        reservationStatus: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.ListQuery.ReservationStatus? = nil,
        workerSid: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.ListHeaders, TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.List>
    {
        try await self.contract.v1.workspaces.tasks.reservations.list(
            workspaceSid: self.workspaceSid,
            taskSid: self.taskSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.ListQuery(
                reservationStatus: reservationStatus,
                workerSid: workerSid,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
