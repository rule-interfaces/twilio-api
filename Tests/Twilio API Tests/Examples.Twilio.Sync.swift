import Twilio_API_Sync

extension Examples {
    static let sync: [String: Reading] = [
        "sync_v1 sync.v1.service.document": reading(Twilio.Sync.ServiceDocument.self),
        "sync_v1 sync.v1.service.document.document_permission": reading(Twilio.Sync.ServiceDocumentPermission.self),
        "sync_v1 sync.v1.service": reading(Twilio.Sync.Service.self),
        "sync_v1 sync.v1.service.sync_stream.stream_message": reading(Twilio.Sync.ServiceSyncStreamStreamMessage.self),
        "sync_v1 sync.v1.service.sync_list": reading(Twilio.Sync.ServiceSyncList.self),
        "sync_v1 sync.v1.service.sync_list.sync_list_item": reading(Twilio.Sync.ServiceSyncListItem.self),
        "sync_v1 sync.v1.service.sync_list.sync_list_permission": reading(Twilio.Sync.ServiceSyncListPermission.self),
        "sync_v1 sync.v1.service.sync_map": reading(Twilio.Sync.ServiceSyncMap.self),
        "sync_v1 sync.v1.service.sync_map.sync_map_item": reading(Twilio.Sync.ServiceSyncMapItem.self),
        "sync_v1 sync.v1.service.sync_map.sync_map_permission": reading(Twilio.Sync.ServiceSyncMapPermission.self),
        "sync_v1 sync.v1.service.sync_stream": reading(Twilio.Sync.ServiceSyncStream.self),
    ]
}
