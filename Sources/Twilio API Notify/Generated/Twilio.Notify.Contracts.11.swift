public import Coder
public import IETF_RFC_3339
public import Twilio_API_Notify_Types

extension Twilio.Notify.Path.V1.Service {
    public struct Bindings: Sendable {
        package let contract: TwilioNotifyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Notify.Path.V1.Service {
    public var bindings: Twilio.Notify.Path.V1.Service.Bindings { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Notify.Path.V1.Service.Bindings {
    public func list(
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        identity: [String]? = nil,
        tag: [String]? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Notify.Failure) -> TwilioNotifyContracts.API.V1.Services.Bindings.Reply.List {
        try await self.contract.v1.services.bindings.list(
            serviceSid: self.serviceSid,
            TwilioNotifyContracts.API.V1.Services.Bindings.Request.ListQuery(startDate: startDate, endDate: endDate, identity: identity, tag: tag, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        identity: String,
        bindingType: TwilioNotifyContracts.API.V1.Services.Bindings.Request.Create.BindingType,
        address: String,
        tag: [String]? = nil,
        notificationProtocolVersion: String? = nil,
        credentialSid: String? = nil,
        endpoint: String? = nil
    ) async throws(Twilio.Notify.Failure) -> Twilio.Notify.ServiceBinding {
        try await self.contract.v1.services.bindings.create(
            serviceSid: self.serviceSid,
            TwilioNotifyContracts.API.V1.Services.Bindings.Request.Create(
                identity: identity,
                bindingType: bindingType,
                address: address,
                tag: tag,
                notificationProtocolVersion: notificationProtocolVersion,
                credentialSid: credentialSid,
                endpoint: endpoint
            )
        )
    }
}
