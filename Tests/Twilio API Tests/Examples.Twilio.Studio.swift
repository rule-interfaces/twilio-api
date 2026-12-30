import Twilio_API_Studio

extension Examples {
    static let studio: [String: Reading] = [
        "studio_v1 studio.v1.flow.engagement": reading(Twilio.Studio.V1FlowEngagement.self),
        "studio_v1 studio.v1.flow.engagement.engagement_context": reading(Twilio.Studio.V1FlowEngagementContext.self),
        "studio_v1 studio.v1.flow.execution": reading(Twilio.Studio.V1FlowExecution.self),
        "studio_v1 studio.v1.flow.execution.execution_context": reading(Twilio.Studio.V1FlowExecutionContext.self),
        "studio_v1 studio.v1.flow.execution.execution_step": reading(Twilio.Studio.V1FlowExecutionStep.self),
        "studio_v1 studio.v1.flow.execution.execution_step.execution_step_context": reading(Twilio.Studio.V1FlowExecutionStepContext.self),
        "studio_v1 studio.v1.flow": reading(Twilio.Studio.V1Flow.self),
        "studio_v1 studio.v1.flow.engagement.step": reading(Twilio.Studio.V1FlowEngagementStep.self),
        "studio_v1 studio.v1.flow.engagement.step.step_context": reading(Twilio.Studio.V1FlowEngagementStepContext.self),
        "studio_v2 studio.v2.flow.execution": reading(Twilio.Studio.V2FlowExecution.self),
        "studio_v2 studio.v2.flow.execution.execution_context": reading(Twilio.Studio.V2FlowExecutionContext.self),
        "studio_v2 studio.v2.flow.execution.execution_step": reading(Twilio.Studio.V2FlowExecutionStep.self),
        "studio_v2 studio.v2.flow.execution.execution_step.execution_step_context": reading(Twilio.Studio.V2FlowExecutionStepContext.self),
        "studio_v2 studio.v2.flow": reading(Twilio.Studio.V2Flow.self),
        "studio_v2 studio.v2.flow.flow_revision": reading(Twilio.Studio.V2FlowRevision.self),
        "studio_v2 studio.v2.flow_validate": reading(Twilio.Studio.V2FlowValidate.self),
        "studio_v2 studio.v2.flow.test_user": reading(Twilio.Studio.V2FlowTestUser.self),
    ]
}
