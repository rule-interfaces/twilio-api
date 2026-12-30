import Twilio_API_Serverless

extension Examples {
    static let serverless: [String: Reading] = [
        "serverless_v1 serverless.v1.service.asset": reading(Twilio.Serverless.ServiceAsset.self),
        "serverless_v1 serverless.v1.service.asset.asset_version": reading(Twilio.Serverless.ServiceAssetVersion.self),
        "serverless_v1 serverless.v1.service.build": reading(Twilio.Serverless.ServiceBuild.self),
        "serverless_v1 serverless.v1.service.build.build_status": reading(Twilio.Serverless.ServiceBuildStatus.self),
        "serverless_v1 serverless.v1.service.build.build_status_details": reading(Twilio.Serverless.ServiceBuildStatusDetails.self),
        "serverless_v1 serverless.v1.service.environment.deployment": reading(Twilio.Serverless.ServiceEnvironmentDeployment.self),
        "serverless_v1 serverless.v1.service.environment": reading(Twilio.Serverless.ServiceEnvironment.self),
        "serverless_v1 serverless.v1.service.function": reading(Twilio.Serverless.ServiceFunction.self),
        "serverless_v1 serverless.v1.service.function.function_version": reading(Twilio.Serverless.ServiceFunctionVersion.self),
        "serverless_v1 serverless.v1.service.function.function_version.function_version_content": reading(Twilio.Serverless.ServiceFunctionVersionContent.self),
        "serverless_v1 serverless.v1.service.environment.log": reading(Twilio.Serverless.ServiceEnvironmentLog.self),
        "serverless_v1 serverless.v1.service": reading(Twilio.Serverless.Service.self),
        "serverless_v1 serverless.v1.service.environment.variable": reading(Twilio.Serverless.ServiceEnvironmentVariable.self),
    ]
}
