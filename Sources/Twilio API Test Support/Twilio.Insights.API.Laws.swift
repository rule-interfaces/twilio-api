public import Twilio_API_Insights

extension Twilio.Insights.API {
    public enum Laws {}
}

extension Twilio.Insights.API.Laws {
    public static func reads(_ call: Twilio.Insights.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Insights.API.router)
    }
}
