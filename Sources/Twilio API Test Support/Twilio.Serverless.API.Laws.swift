public import Twilio_API_Serverless

extension Twilio.Serverless.API {
    public enum Laws {}
}

extension Twilio.Serverless.API.Laws {
    public static func reads(_ call: Twilio.Serverless.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Serverless.API.router)
    }
}
