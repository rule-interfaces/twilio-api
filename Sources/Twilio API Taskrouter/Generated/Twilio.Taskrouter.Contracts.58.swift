public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace.Worker {
    public struct Reservations: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let workerSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Worker {
    public var reservations: Twilio.Taskrouter.Path.V1.Workspace.Worker.Reservations { .init(contract: contract, workspaceSid: workspaceSid, workerSid: workerSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Worker.Reservations {
    public func list(
        reservationStatus: TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reservations.Request.ListQuery.ReservationStatus? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reservations.Reply.List {
        try await self.contract.v1.workspaces.workers.reservations.list(
            workspaceSid: self.workspaceSid,
            workerSid: self.workerSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reservations.Request.ListQuery(reservationStatus: reservationStatus, pageSize: pageSize, page: page, pageToken: pageToken)
        ).body
    }

    public func listReply(
        reservationStatus: TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reservations.Request.ListQuery.ReservationStatus? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reservations.Reply.ListHeaders, TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reservations.Reply.List>
    {
        try await self.contract.v1.workspaces.workers.reservations.list(
            workspaceSid: self.workspaceSid,
            workerSid: self.workerSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reservations.Request.ListQuery(reservationStatus: reservationStatus, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
