public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V1.Voice {
    public struct Summaries: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V1.Voice {
    public var summaries: Twilio.Insights.Path.V1.Voice.Summaries { .init(contract: contract) }
}

extension Twilio.Insights.Path.V1.Voice.Summaries {
    public func list(
        from: String? = nil,
        to: String? = nil,
        fromCarrier: String? = nil,
        toCarrier: String? = nil,
        fromCountryCode: String? = nil,
        toCountryCode: String? = nil,
        verifiedCaller: Bool? = nil,
        hasTag: Bool? = nil,
        startTime: String? = nil,
        endTime: String? = nil,
        callType: String? = nil,
        callState: String? = nil,
        direction: String? = nil,
        processingState: TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery.ProcessingState? = nil,
        sortBy: TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery.SortBy? = nil,
        subaccount: String? = nil,
        abnormalSession: Bool? = nil,
        answeredBy: TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery.AnsweredBy? = nil,
        answeredByAnnotation: String? = nil,
        connectivityIssueAnnotation: String? = nil,
        qualityIssueAnnotation: String? = nil,
        spamAnnotation: Bool? = nil,
        callScoreAnnotation: String? = nil,
        brandedEnabled: Bool? = nil,
        voiceIntegrityEnabled: Bool? = nil,
        brandedBundleSid: String? = nil,
        brandedLogo: Bool? = nil,
        brandedType: String? = nil,
        brandedUseCase: String? = nil,
        brandedCallReason: String? = nil,
        voiceIntegrityBundleSid: String? = nil,
        voiceIntegrityUseCase: String? = nil,
        businessProfileIdentity: String? = nil,
        businessProfileIndustry: String? = nil,
        businessProfileBundleSid: String? = nil,
        businessProfileType: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Insights.Failure) -> TwilioInsightsContracts.API.V1.Voice.Summaries.Reply.List {
        try await self.contract.v1.voice.summaries.list(
            TwilioInsightsContracts.API.V1.Voice.Summaries.Request.ListQuery(
                from: from,
                to: to,
                fromCarrier: fromCarrier,
                toCarrier: toCarrier,
                fromCountryCode: fromCountryCode,
                toCountryCode: toCountryCode,
                verifiedCaller: verifiedCaller,
                hasTag: hasTag,
                startTime: startTime,
                endTime: endTime,
                callType: callType,
                callState: callState,
                direction: direction,
                processingState: processingState,
                sortBy: sortBy,
                subaccount: subaccount,
                abnormalSession: abnormalSession,
                answeredBy: answeredBy,
                answeredByAnnotation: answeredByAnnotation,
                connectivityIssueAnnotation: connectivityIssueAnnotation,
                qualityIssueAnnotation: qualityIssueAnnotation,
                spamAnnotation: spamAnnotation,
                callScoreAnnotation: callScoreAnnotation,
                brandedEnabled: brandedEnabled,
                voiceIntegrityEnabled: voiceIntegrityEnabled,
                brandedBundleSid: brandedBundleSid,
                brandedLogo: brandedLogo,
                brandedType: brandedType,
                brandedUseCase: brandedUseCase,
                brandedCallReason: brandedCallReason,
                voiceIntegrityBundleSid: voiceIntegrityBundleSid,
                voiceIntegrityUseCase: voiceIntegrityUseCase,
                businessProfileIdentity: businessProfileIdentity,
                businessProfileIndustry: businessProfileIndustry,
                businessProfileBundleSid: businessProfileBundleSid,
                businessProfileType: businessProfileType,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
