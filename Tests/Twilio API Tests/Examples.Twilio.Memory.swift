import Twilio_API_Memory

extension Examples {
    static let memory: [String: Reading] = [
        "memory_v1 MemoryRetrievalResponse": reading(Twilio.Memory.MemoryRetrievalResponse.self),
        "memory_v1 ObservationInfo": reading(Twilio.Memory.ObservationInfo.self),
        "memory_v1 SummaryInfo": reading(Twilio.Memory.SummaryInfo.self),
        "memory_v1 BulkOperationCreatedResponse": reading(Twilio.Memory.BulkOperationCreatedResponse.self),
        "memory_v1 FullTrait": reading(Twilio.Memory.FullTrait.self),
        "memory_v1 IdentityResolutionSettings": reading(Twilio.Memory.IdentityResolutionSettings.self),
        "memory_v1 TraitGroup": reading(Twilio.Memory.TraitGroup.self),
        "memory_v1 DataMappingList": reading(Twilio.Memory.DataMappingList.self),
        "memory_v1 ProfileImportCreatedResponse": reading(Twilio.Memory.ProfileImportCreatedResponse.self),
    ]
}
