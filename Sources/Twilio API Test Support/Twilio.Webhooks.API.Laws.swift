public import Twilio_API_Webhooks

extension Twilio.Webhooks.API {
    public enum Laws {}
}

extension Twilio.Webhooks.API.Laws {
    public static func reads(_ call: Twilio.Webhooks.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Webhooks.API.router)
    }
}
