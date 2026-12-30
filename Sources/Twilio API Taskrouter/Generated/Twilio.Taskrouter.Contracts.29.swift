public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1 {
    public struct Workspace: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
    }
}

extension Twilio.Taskrouter.Path.V1 {
    public func workspace(_ workspaceSid: String) -> Twilio.Taskrouter.Path.V1.Workspace { .init(contract: contract, workspaceSid: workspaceSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace {
    public func get() async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.Workspace { try await self.contract.v1.workspaces.get(workspaceSid: self.workspaceSid).body }

    public func update(
        defaultActivitySid: String? = nil,
        eventCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        eventsFilter: String? = nil,
        friendlyName: String? = nil,
        multiTaskEnabled: Bool? = nil,
        timeoutActivitySid: String? = nil,
        prioritizeQueueOrder: TwilioTaskrouterContracts.API.V1.Workspaces.Request.Update.PrioritizeQueueOrder? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.Workspace {
        try await self.contract.v1.workspaces.update(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Request.Update(
                defaultActivitySid: defaultActivitySid,
                eventCallbackUrl: eventCallbackUrl,
                eventsFilter: eventsFilter,
                friendlyName: friendlyName,
                multiTaskEnabled: multiTaskEnabled,
                timeoutActivitySid: timeoutActivitySid,
                prioritizeQueueOrder: prioritizeQueueOrder
            )
        ).body
    }

    public func delete() async throws(Twilio.Taskrouter.Failure) { _ = try await self.contract.v1.workspaces.delete(workspaceSid: self.workspaceSid) }

    public func getReply() async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Reply.GetHeaders, Twilio.Taskrouter.Workspace> {
        try await self.contract.v1.workspaces.get(workspaceSid: self.workspaceSid)
    }

    public func updateReply(
        defaultActivitySid: String? = nil,
        eventCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        eventsFilter: String? = nil,
        friendlyName: String? = nil,
        multiTaskEnabled: Bool? = nil,
        timeoutActivitySid: String? = nil,
        prioritizeQueueOrder: TwilioTaskrouterContracts.API.V1.Workspaces.Request.Update.PrioritizeQueueOrder? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Reply.UpdateHeaders, Twilio.Taskrouter.Workspace> {
        try await self.contract.v1.workspaces.update(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Request.Update(
                defaultActivitySid: defaultActivitySid,
                eventCallbackUrl: eventCallbackUrl,
                eventsFilter: eventsFilter,
                friendlyName: friendlyName,
                multiTaskEnabled: multiTaskEnabled,
                timeoutActivitySid: timeoutActivitySid,
                prioritizeQueueOrder: prioritizeQueueOrder
            )
        )
    }

    public func deleteReply() async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Reply.DeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.v1.workspaces.delete(workspaceSid: self.workspaceSid)
    }
}
