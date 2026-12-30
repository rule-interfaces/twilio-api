public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Messages: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var messages: Twilio.Path.Account.Messages { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.Messages {
    public func list(
        to: String? = nil,
        from: String? = nil,
        dateSent: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateSent2: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateSent3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Messages.Reply.List {
        try await self.contract.accounts.messages.list(
            accountSid: self.accountSid,
            TwilioContracts2.Accounts.Messages.Request.ListQuery(
                to: to,
                from: from,
                dateSent: dateSent,
                dateSent2: dateSent2,
                dateSent3: dateSent3,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func create(
        to: String,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        applicationSid: String? = nil,
        maxPrice: Double? = nil,
        provideFeedback: Bool? = nil,
        attempt: Int64? = nil,
        validityPeriod: Int64? = nil,
        forceDelivery: Bool? = nil,
        contentRetention: TwilioContracts2.Accounts.Messages.Request.Create.ContentRetention? = nil,
        addressRetention: TwilioContracts2.Accounts.Messages.Request.Create.AddressRetention? = nil,
        smartEncoded: Bool? = nil,
        persistentAction: [String]? = nil,
        trafficType: String? = nil,
        shortenUrls: Bool? = nil,
        scheduleType: String? = nil,
        sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sendAsMms: Bool? = nil,
        contentVariables: String? = nil,
        messageIntent: String? = nil,
        riskCheck: TwilioContracts2.Accounts.Messages.Request.Create.RiskCheck? = nil,
        from: String? = nil,
        fallbackFrom: String? = nil,
        messagingServiceSid: String? = nil,
        body: String? = nil,
        mediaUrl: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
        contentSid: String? = nil
    ) async throws(Twilio.Failure) -> Twilio.Message {
        try await self.contract.accounts.messages.create(
            accountSid: self.accountSid,
            TwilioContracts2.Accounts.Messages.Request.Create(
                to: to,
                statusCallback: statusCallback,
                applicationSid: applicationSid,
                maxPrice: maxPrice,
                provideFeedback: provideFeedback,
                attempt: attempt,
                validityPeriod: validityPeriod,
                forceDelivery: forceDelivery,
                contentRetention: contentRetention,
                addressRetention: addressRetention,
                smartEncoded: smartEncoded,
                persistentAction: persistentAction,
                trafficType: trafficType,
                shortenUrls: shortenUrls,
                scheduleType: scheduleType,
                sendAt: sendAt,
                sendAsMms: sendAsMms,
                contentVariables: contentVariables,
                messageIntent: messageIntent,
                riskCheck: riskCheck,
                from: from,
                fallbackFrom: fallbackFrom,
                messagingServiceSid: messagingServiceSid,
                body: body,
                mediaUrl: mediaUrl,
                contentSid: contentSid
            )
        )
    }
}
