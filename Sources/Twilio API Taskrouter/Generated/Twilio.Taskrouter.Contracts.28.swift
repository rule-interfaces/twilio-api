public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1 {
    public struct Workspaces: Sendable {
        package let contract: TwilioTaskrouterContracts.API
    }
}

extension Twilio.Taskrouter.Path.V1 {
    public var workspaces: Twilio.Taskrouter.Path.V1.Workspaces { .init(contract: contract) }
}

extension Twilio.Taskrouter.Path.V1.Workspaces {
    public func list(
        friendlyName: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> TwilioTaskrouterContracts.API.V1.Workspaces.Reply.List {
        try await self.contract.v1.workspaces.list(TwilioTaskrouterContracts.API.V1.Workspaces.Request.ListQuery(friendlyName: friendlyName, pageSize: pageSize, page: page, pageToken: pageToken)).body
    }

    public func create(
        friendlyName: String,
        eventCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        eventsFilter: String? = nil,
        multiTaskEnabled: Bool? = nil,
        template: String? = nil,
        prioritizeQueueOrder: TwilioTaskrouterContracts.API.V1.Workspaces.Request.Create.PrioritizeQueueOrder? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.Workspace {
        try await self.contract.v1.workspaces.create(
            TwilioTaskrouterContracts.API.V1.Workspaces.Request.Create(
                friendlyName: friendlyName,
                eventCallbackUrl: eventCallbackUrl,
                eventsFilter: eventsFilter,
                multiTaskEnabled: multiTaskEnabled,
                template: template,
                prioritizeQueueOrder: prioritizeQueueOrder
            )
        ).body
    }

    public func listReply(
        friendlyName: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Reply.ListHeaders, TwilioTaskrouterContracts.API.V1.Workspaces.Reply.List> {
        try await self.contract.v1.workspaces.list(TwilioTaskrouterContracts.API.V1.Workspaces.Request.ListQuery(friendlyName: friendlyName, pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func createReply(
        friendlyName: String,
        eventCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        eventsFilter: String? = nil,
        multiTaskEnabled: Bool? = nil,
        template: String? = nil,
        prioritizeQueueOrder: TwilioTaskrouterContracts.API.V1.Workspaces.Request.Create.PrioritizeQueueOrder? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Reply.CreateHeaders, Twilio.Taskrouter.Workspace> {
        try await self.contract.v1.workspaces.create(
            TwilioTaskrouterContracts.API.V1.Workspaces.Request.Create(
                friendlyName: friendlyName,
                eventCallbackUrl: eventCallbackUrl,
                eventsFilter: eventsFilter,
                multiTaskEnabled: multiTaskEnabled,
                template: template,
                prioritizeQueueOrder: prioritizeQueueOrder
            )
        )
    }
}
