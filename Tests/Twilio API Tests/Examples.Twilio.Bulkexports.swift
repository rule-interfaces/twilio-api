import Twilio_API_Bulkexports

extension Examples {
    static let bulkexports: [String: Reading] = [
        "bulkexports_v1 bulkexports.v1.export.day": reading(Twilio.Bulkexports.ExportDay.self),
        "bulkexports_v1 bulkexports.v1.export": reading(Twilio.Bulkexports.Export.self),
        "bulkexports_v1 bulkexports.v1.export_configuration": reading(Twilio.Bulkexports.ExportConfiguration.self),
        "bulkexports_v1 bulkexports.v1.export.export_custom_job": reading(Twilio.Bulkexports.ExportCustomJob.self),
        "bulkexports_v1 bulkexports.v1.export.job": reading(Twilio.Bulkexports.ExportJob.self),
    ]
}
