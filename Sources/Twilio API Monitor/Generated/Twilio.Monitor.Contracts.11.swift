public import Coder
public import IETF_RFC_3339
public import Twilio_API_Monitor_Types

extension Twilio.Monitor.Path.V1 {
    public struct Events: Sendable {
        package let contract: TwilioMonitorContracts.API
    }
}

extension Twilio.Monitor.Path.V1 {
    public var events: Twilio.Monitor.Path.V1.Events { .init(contract: contract) }
}

extension Twilio.Monitor.Path.V1.Events {
    public func list(
        actorSid: String? = nil,
        eventType: String? = nil,
        resourceSid: String? = nil,
        sourceIpAddress: String? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Monitor.Failure) -> TwilioMonitorContracts.API.V1.Events.Reply.List {
        try await self.contract.v1.events.list(
            TwilioMonitorContracts.API.V1.Events.Request.ListQuery(
                actorSid: actorSid,
                eventType: eventType,
                resourceSid: resourceSid,
                sourceIpAddress: sourceIpAddress,
                startDate: startDate,
                endDate: endDate,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
