# FilesQuotaApi

All URIs are relative to *https://your-docspace.onlyoffice.com*

Method | HTTP request | Description
------------- | ------------- | -------------
[**resetRoomQuota**](FilesQuotaApi.md#resetroomquota) | **PUT** /api/2.0/files/rooms/resetquota | Reset the room quota limit
[**updateRoomsQuota**](FilesQuotaApi.md#updateroomsquota) | **PUT** /api/2.0/files/rooms/roomquota | Change the room quota limit


# **resetRoomQuota**
```swift
    open class func resetRoomQuota(updateRoomsRoomIdsRequestDto: UpdateRoomsRoomIdsRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderArrayWrapper
```

Restores the default room quota of the portal on each listed room. AI projects, Knowledge rooms and  Instructions rooms get the default AI agent quota instead. It returns the updated rooms in the order of  `roomIds`. This does not remove the limit. The room then follows the portal default, which a  DocSpace admin can change at any time. Requires the room manager role in each room. Other callers get 403.  The call changes data, and you can repeat it with the same body. The call skips unknown rooms and rooms in  third-party storage. The call is not atomic. If a room fails, the rooms before it keep the default, and the  rest keep their limit. It returns 403 if the room quota feature is off, or a room is in Trash or the archive.  For AI projects, Knowledge rooms and Instructions rooms, it checks the AI agent quota feature instead. To give  the rooms their own value, use `PUT api/2.0/files/rooms/roomquota`. To remove the custom limit, send a  `quota` of `-1` to `PUT api/2.0/files/rooms/{id}`. If a number in  `roomIds` is not a 32-bit integer, the call returns 400.  Raises the `room.updated` webhook for every listed room, even when its quota does not change. Raises the `agent.updated` webhook instead for a listed AI agent. Raises the `skillSet.updated` webhook instead for a listed skill set. Raises the `knowledgeBase.updated` webhook instead for a listed knowledge base. Raises the `folder.updated` webhook instead for a listed ID that is a folder, not a room.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/reset-room-quota/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **updateRoomsRoomIdsRequestDto** | [**UpdateRoomsRoomIdsRequestDto**](UpdateRoomsRoomIdsRequestDto.md) |  | [optional] 

### Return type

[**FolderArrayWrapper**](FolderArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let updateRoomsRoomIdsRequestDto = UpdateRoomsRoomIdsRequestDto(roomIds: [DuplicateRequestDto_allOf_fileIds()]) // UpdateRoomsRoomIdsRequestDto |  (optional)

// Reset the room quota limit
do {
    let response = try await FilesQuotaApi.resetRoomQuota(updateRoomsRoomIdsRequestDto: updateRoomsRoomIdsRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateRoomsQuota**
```swift
    open class func updateRoomsQuota(updateRoomsQuotaRequestDto: UpdateRoomsQuotaRequestDto? = nil, apiConfiguration: OpenAPIClientAPIConfiguration = OpenAPIClientAPIConfiguration.shared) async throws(ErrorResponse) -> FolderArrayWrapper
```

Sets one custom storage limit, in bytes, on each listed room. It returns the updated rooms in the order of  `roomIds`. Requires the room manager role in each room. Other callers get 403. The call changes data, and you  can repeat it with the same body. A room that already has this limit stays the same and is still returned.  The call skips unknown rooms and rooms in third-party storage. The call is not atomic. If a room fails, the  rooms before it keep the new limit. So check each room after a failed call. The call returns 403 if the room  quota feature is turned off, or `quota` exceeds the portal storage limit. For AI projects, Knowledge rooms  and Instructions rooms, it checks the AI agent quota feature instead. It also returns 403 for a room in Trash  or in the archive. To restore the portal default, use `PUT api/2.0/files/rooms/resetquota`. To remove the  custom limit, send a `quota` of `-1` to `PUT api/2.0/files/rooms/{id}`. If a number in  `roomIds` is not a 32-bit integer, the call returns 400.  Raises the `room.updated` webhook for every listed room, even when its quota does not change. Raises the `agent.updated` webhook instead for a listed AI agent. Raises the `skillSet.updated` webhook instead for a listed skill set. Raises the `knowledgeBase.updated` webhook instead for a listed knowledge base. Raises the `folder.updated` webhook instead for a listed ID that is a folder, not a room.

For more information, see [api.onlyoffice.com](https://api.onlyoffice.com/docspace/api-backend/usage-api/update-rooms-quota/).

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **updateRoomsQuotaRequestDto** | [**UpdateRoomsQuotaRequestDto**](UpdateRoomsQuotaRequestDto.md) |  | [optional] 

### Return type

[**FolderArrayWrapper**](FolderArrayWrapper.md)

### Authorization

[Basic](../README.md#Basic), [OAuth2](../README.md#OAuth2), [ApiKeyBearer](../README.md#ApiKeyBearer), [asc_auth_key](../README.md#asc_auth_key), [Bearer](../README.md#Bearer), [OpenId](../README.md#OpenId)

### Example
```swift
// The following code samples are still beta. For any issue, please report via http://github.com/OpenAPITools/openapi-generator/issues/new
import OpenAPIClient

let updateRoomsQuotaRequestDto = UpdateRoomsQuotaRequestDto(roomIds: [DuplicateRequestDto_allOf_fileIds()], quota: 123) // UpdateRoomsQuotaRequestDto |  (optional)

// Change the room quota limit
do {
    let response = try await FilesQuotaApi.updateRoomsQuota(updateRoomsQuotaRequestDto: updateRoomsQuotaRequestDto)
    dump(response)
} catch {
    print(error)
}
```

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

