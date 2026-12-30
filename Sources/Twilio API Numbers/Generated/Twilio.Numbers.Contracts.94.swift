public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V2.ShortCodes {
    public struct Application: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let sid: String
    }
}

extension Twilio.Numbers.Path.V2.ShortCodes {
    public func application(_ sid: String) -> Twilio.Numbers.Path.V2.ShortCodes.Application { .init(contract: contract, sid: sid) }
}

extension Twilio.Numbers.Path.V2.ShortCodes.Application {
    public func get() async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.ShortCodeApplication { try await self.contract.v2.shortCodes.applications.get(sid: self.sid) }
}
