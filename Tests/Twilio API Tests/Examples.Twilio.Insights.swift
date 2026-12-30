import Twilio_API_Insights

extension Examples {
    static let insights: [String: Reading] = [
        "insights_v1 insights.v1.account_settings": reading(Twilio.Insights.V1AccountSettings.self),
        "insights_v1 insights.v1.call.annotation": reading(Twilio.Insights.V1CallAnnotation.self),
        "insights_v1 insights.v1.call": reading(Twilio.Insights.V1Call.self),
        "insights_v1 insights.v1.call_summaries": reading(Twilio.Insights.V1CallSummaries.self),
        "insights_v1 insights.v1.conference": reading(Twilio.Insights.V1Conference.self),
        "insights_v1 insights.v1.conference.conference_participant": reading(Twilio.Insights.V1ConferenceParticipant.self),
        "insights_v1 insights.v1.call.event": reading(Twilio.Insights.V1CallEvent.self),
        "insights_v1 insights.v1.call.metric": reading(Twilio.Insights.V1CallMetric.self),
        "insights_v1 insights.v1.call.summary": reading(Twilio.Insights.V1CallSummary.self),
        "insights_v1 insights.v1.video_room_summary.video_participant_summary": reading(Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary.self),
        "insights_v1 insights.v1.video_room_summary": reading(Twilio.Insights.V1VideoRoomSummary.self),
        "insights_v2 insights.v2.create_report_response": reading(Twilio.Insights.V2CreateReportResponse.self),
        "insights_v2 insights.v2.account_report": reading(Twilio.Insights.V2AccountReport.self),
        "insights_v2 insights.v2.inbound_phone_number_report": reading(Twilio.Insights.V2InboundPhoneNumberReport.self),
        "insights_v2 insights.v2.outbound_phone_number_report": reading(Twilio.Insights.V2OutboundPhoneNumberReport.self),
        "insights_v3 QueryJobSubmitResponse": reading(Twilio.Insights.QueryJobSubmitResponse.self),
        "insights_v3 QueryJobListResponse": reading(Twilio.Insights.QueryJobListResponse.self),
        "insights_v3 QueryJobStatusResponse": reading(Twilio.Insights.QueryJobStatusResponse.self),
        "insights_v3 InsightsQueryResponse": reading(Twilio.Insights.InsightsQueryResponse.self),
    ]
}
