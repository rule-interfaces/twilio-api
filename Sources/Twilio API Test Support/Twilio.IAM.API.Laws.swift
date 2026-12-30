public import Twilio_API_IAM

extension Twilio.IAM.API {
    public enum Laws {}
}

extension Twilio.IAM.API.Laws {
    public static func reads(_ call: Twilio.IAM.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.IAM.API.router)
    }
}
