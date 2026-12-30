public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Events_Types

extension Twilio.Events.Path.V1 {
    public struct Sink: Sendable {
        package let contract: TwilioEventsContracts.API
        package let sid: String
    }
}

extension Twilio.Events.Path.V1 {
    public func sink(_ sid: String) -> Twilio.Events.Path.V1.Sink { .init(contract: contract, sid: sid) }
}

extension Twilio.Events.Path.V1.Sink {
    public func get() async throws(Twilio.Events.Failure) -> Twilio.Events.Sink { try await self.contract.v1.sinks.get(sid: self.sid) }

    public func update(description: String) async throws(Twilio.Events.Failure) -> Twilio.Events.Sink {
        try await self.contract.v1.sinks.update(sid: self.sid, TwilioEventsContracts.API.V1.Sinks.Request.Update(description: description))
    }

    public func delete() async throws(Twilio.Events.Failure) { try await self.contract.v1.sinks.delete(sid: self.sid) }

    public func test() async throws(Twilio.Events.Failure) -> Twilio.Events.SinkTest { try await self.contract.v1.sinks.test(sid: self.sid).body }

    public func validate(testId: String) async throws(Twilio.Events.Failure) -> Twilio.Events.SinkValidate {
        try await self.contract.v1.sinks.validate(sid: self.sid, TwilioEventsContracts.API.V1.Sinks.Request.Validate(testId: testId))
    }

    public func testReply() async throws(Twilio.Events.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Events.SinkTest> { try await self.contract.v1.sinks.test(sid: self.sid) }
}
